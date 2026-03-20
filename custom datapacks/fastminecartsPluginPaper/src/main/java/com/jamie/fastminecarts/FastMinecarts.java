package com.jamie.fastminecarts;

import org.bukkit.command.Command;
import org.bukkit.command.CommandSender;
import org.bukkit.entity.Minecart;
import org.bukkit.entity.Player;
import org.bukkit.plugin.java.JavaPlugin;
import org.jetbrains.annotations.NotNull;

public class FastMinecarts extends JavaPlugin {

    @Override
    public void onEnable() {
        saveDefaultConfig();
        getServer().getPluginManager().registerEvents(new MinecartListener(this), this);

        // Handle players who were already riding minecarts when the server restarted.
        applyToCurrentRiders();

        getLogger().info("Enabled. max-speed=" + getConfig().getDouble("max-speed") + " blocks/tick.");
    }

    @Override
    public void onDisable() {
        // Clean up all boosted carts so the tag doesn't persist across restarts
        // with the plugin removed.
        for (var world : getServer().getWorlds()) {
            for (var minecart : world.getEntitiesByClass(Minecart.class)) {
                minecart.removeScoreboardTag(MinecartListener.BOOSTED_TAG);
                minecart.setMaxSpeed(0.4);
            }
        }
        getLogger().info("Disabled. Minecart speeds reset to vanilla.");
    }

    /**
     * Scans online players on startup and boosts any minecart they are already
     * sitting in. This covers the case where the server restarted mid-ride.
     */
    private void applyToCurrentRiders() {
        // Strip orphaned tags first — a crash would have skipped onDisable, leaving
        // ro_boosted saved in entity NBT on unmanned carts from the previous session.
        for (var world : getServer().getWorlds()) {
            for (var minecart : world.getEntitiesByClass(Minecart.class)) {
                minecart.removeScoreboardTag(MinecartListener.BOOSTED_TAG);
                minecart.setMaxSpeed(0.4);
            }
        }

        // Now reapply only to carts with a player currently inside.
        double maxSpeed = getConfig().getDouble("max-speed", 3.635);
        for (Player player : getServer().getOnlinePlayers()) {
            if (player.getVehicle() instanceof Minecart minecart) {
                minecart.setMaxSpeed(maxSpeed);
                minecart.addScoreboardTag(MinecartListener.BOOSTED_TAG);
            }
        }
    }

    @Override
    public boolean onCommand(@NotNull CommandSender sender, @NotNull Command command,
                             @NotNull String label, @NotNull String[] args) {
        if (!sender.hasPermission("fastminecarts.admin")) {
            sender.sendMessage("§cNo permission.");
            return true;
        }
        if (args.length == 0) {
            sender.sendMessage("§eUsage: /fastminecarts <reload|speed <value>>");
            return true;
        }
        switch (args[0].toLowerCase()) {
            case "reload" -> {
                reloadConfig();
                applyToCurrentRiders();
                sender.sendMessage("§aConfig reloaded. max-speed=" + getConfig().getDouble("max-speed"));
            }
            case "speed" -> {
                if (args.length < 2) {
                    sender.sendMessage("§eUsage: /fastminecarts speed <value>");
                    return true;
                }
                try {
                    double speed = Double.parseDouble(args[1]);
                    if (speed < 0.1 || speed > 10.0) {
                        sender.sendMessage("§cMust be between 0.1 and 10.0 blocks/tick.");
                        return true;
                    }
                    getConfig().set("max-speed", speed);
                    saveConfig();
                    sender.sendMessage("§amax-speed set to " + speed + " blocks/tick.");
                } catch (NumberFormatException e) {
                    sender.sendMessage("§cNot a valid number: " + args[1]);
                }
            }
            default -> sender.sendMessage("§eUsage: /fastminecarts <reload|speed <value>>");
        }
        return true;
    }
}
