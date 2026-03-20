package com.jamie.fastminecarts;

import org.bukkit.entity.Minecart;
import org.bukkit.entity.Player;
import org.bukkit.event.EventHandler;
import org.bukkit.event.Listener;
import org.bukkit.event.entity.PlayerDeathEvent;
import org.bukkit.event.player.PlayerQuitEvent;
import org.bukkit.event.vehicle.VehicleDestroyEvent;
import org.bukkit.event.vehicle.VehicleEnterEvent;
import org.bukkit.event.vehicle.VehicleExitEvent;

public class MinecartListener implements Listener {

    // Tag read by the datapack's tick_main.mcfunction to decide whether to boost.
    static final String BOOSTED_TAG = "ro_boosted";

    private final FastMinecarts plugin;

    public MinecartListener(FastMinecarts plugin) {
        this.plugin = plugin;
    }

    @EventHandler(ignoreCancelled = true)
    public void onPlayerBoard(VehicleEnterEvent event) {
        if (!(event.getVehicle() instanceof Minecart minecart)) return;
        if (!(event.getEntered() instanceof Player)) return;
        if (!minecart.isValid()) return;

        double maxSpeed = plugin.getConfig().getDouble("max-speed", 3.635);
        minecart.setMaxSpeed(maxSpeed);
        minecart.addScoreboardTag(BOOSTED_TAG);
    }

    @EventHandler(ignoreCancelled = true)
    public void onPlayerDismount(VehicleExitEvent event) {
        if (!(event.getVehicle() instanceof Minecart minecart)) return;
        if (!(event.getExited() instanceof Player)) return;
        if (!minecart.isValid()) return;

        minecart.setMaxSpeed(0.4);
        minecart.removeScoreboardTag(BOOSTED_TAG);
    }

    /**
     * Safety net for disconnect/kick mid-ride.
     * VehicleExitEvent is not guaranteed to fire when a connection drops.
     */
    @EventHandler
    public void onPlayerQuit(PlayerQuitEvent event) {
        if (!(event.getPlayer().getVehicle() instanceof Minecart minecart)) return;
        if (!minecart.isValid()) return;
        minecart.setMaxSpeed(0.4);
        minecart.removeScoreboardTag(BOOSTED_TAG);
    }

    /**
     * Safety net for player death mid-ride.
     * PlayerQuitEvent does not fire on death, and VehicleExitEvent is not
     * guaranteed to fire during entity death sequencing.
     */
    @EventHandler
    public void onPlayerDeath(PlayerDeathEvent event) {
        if (!(event.getPlayer().getVehicle() instanceof Minecart minecart)) return;
        if (!minecart.isValid()) return;
        minecart.setMaxSpeed(0.4);
        minecart.removeScoreboardTag(BOOSTED_TAG);
    }

    /**
     * Safety net for the cart being destroyed while a player is inside —
     * e.g. TNT, another player breaking it. The entity is about to be removed,
     * so we clean the tag before it goes. VehicleExitEvent may not fire first.
     */
    @EventHandler(ignoreCancelled = true)
    public void onVehicleDestroy(VehicleDestroyEvent event) {
        if (!(event.getVehicle() instanceof Minecart minecart)) return;
        minecart.setMaxSpeed(0.4);
        minecart.removeScoreboardTag(BOOSTED_TAG);
    }
}
