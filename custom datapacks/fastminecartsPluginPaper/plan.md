If you want to speed up minecarts without taking the server down with it, you actually have a few options ranging from a built-in vanilla feature to writing your own custom implementation. 

Here is the breakdown of the best alternatives, plus the architectural blueprint for building one from scratch.

### **1. The Vanilla 1.21 Solution (No Plugin Required)**
You might not need a plugin at all. Starting in the 1.21.2 snapshots, Mojang actually introduced an experimental vanilla feature specifically to address slow minecarts. 

If you enable the **Minecart Improvements** experimental datapack on your server, you gain access to a new vanilla gamerule:
`/gamerule minecartMaxSpeed <value>`

This allows you to set the top speed anywhere from `1` to `1000` blocks per second without relying on third-party physics calculations. 

### **2. Stable Plugin Alternatives**
If you don't want to enable experimental vanilla features, these two plugins are built for modern Paper (1.21+) and handle chunk-loading much more gracefully than FastMinecarts.

*   **EnhancedRails:** This is explicitly built for Paper 1.21.4+. It allows you to set global speed multipliers, but its best feature is the "Smart Slowdown System." You can configure it so that placing a specific block (like gravel) underneath a curved rail automatically slows the cart down, preventing the high-speed derailments that crash servers.
*   **hsrails (High-Speed Rails):** Instead of making all minecarts fast, this plugin requires you to place a Redstone Block *under* a Powered Rail to create a high-speed track. It pushes carts to about 32 m/s (rocket-powered elytra speed) and is highly optimized.

---

### **3. How to Build Your Own Minecart Plugin**
Building this yourself is a great software engineering project. The Paper API is a standard event-driven Java framework, and you are already running Java 21 on the server.

Here is the technical blueprint for building a safe minecart speed modifier. 

#### **A. Project Architecture**
You will need a standard Java project using Gradle or Maven. 
1.  **Dependencies:** Pull in the `io.papermc.paper:paper-api:1.21.11-R0.1-SNAPSHOT` artifact.
2.  **Plugin.yml:** Create this file in your resources folder to define your main class and plugin metadata.
3.  **Main Class:** Create a class that extends `org.bukkit.plugin.java.JavaPlugin`. This acts as your entry point (`onEnable` and `onDisable`).

#### **B. The Implementation Logic**
The Spigot/Paper API handles minecarts as `Vehicle` entities. You need to register an Event Listener to intercept when a minecart is created or placed on a track.

```java
import org.bukkit.entity.Minecart;
import org.bukkit.event.EventHandler;
import org.bukkit.event.Listener;
import org.bukkit.event.vehicle.VehicleCreateEvent;

public class MinecartListener implements Listener {
    
    @EventHandler
    public void onMinecartCreate(VehicleCreateEvent event) {
        if (event.getVehicle() instanceof Minecart minecart) {
            // Vanilla default is 0.4 blocks per tick (8 m/s)
            // Setting this to 1.6 makes it 32 m/s
            minecart.setMaxSpeed(1.6D); 
        }
    }
}
```

#### **C. The "Physics Trap" (How to avoid crashing)**
The reason `FastMinecarts` crashed your server is because Minecraft's physics engine fundamentally breaks at high velocities. If a minecart moves too fast across a chunk boundary into an unloaded chunk, the main thread halts to synchronously load the chunk block data to calculate the rail path. 

If you decide to manipulate the minecart's velocity vector directly (e.g., `minecart.getVelocity()`) instead of using `setMaxSpeed()`, you must implement safeguards:
*   **Vector Clamping:** Calculate the dot product of the velocity vector against the track direction. If the track curves, manually clamp the $x$ and $z$ velocity magnitudes so the cart doesn't skip the rail block entirely.
*   **Asynchronous Chunk Checks:** Before applying a massive velocity vector, query the server to ensure the destination chunk is loaded using `world.getChunkAtAsync()`. If it isn't, gracefully decelerate the minecart rather than forcing a synchronous chunk load on the main thread.

Would you like me to generate the foundational `build.gradle` and `plugin.yml` files so you can start compiling your own plugin?