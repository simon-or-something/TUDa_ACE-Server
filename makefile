SERVER_NAME := ./servers/purpur-1.21.11-2538.jar
WORLD := ace-smp3
HEAP_MAX := 4G
HEAP_MIN := 3G

JFLAGS := -Xms$(HEAP_MIN) -Xmx$(HEAP_MAX)
JEXTRA := nogui

#MINECRAFT_DEPS := cache config libraries logs banned-ips.json banned-players.json bukkit.yml commands.yml eula.txt help.yml ops.json permissions.yml purpur.yml README.md server-icon.png server.properties usercache.json version_history.json whitelist.json .console_history
MINECRAFT_DEPS := config libraries banned-ips.json banned-players.json bukkit.yml commands.yml help.yml ops.json permissions.yml purpur.yml README.md server-icon.png server.properties usercache.json version_history.json whitelist.json
WORLD_DEPS := $(wildcard $(WORLD)*)
EXTENSIONS_DEPS := mods plugins servers versions

.PHONY: run fabric purpur

run: $(SERVER_NAME)
	playit &
	java $(JFLAGS) -jar $< $(JEXTRA)

fabric:
	java $(JFLAGS) -jar ./servers/fabric-server-mc.1.21.11-loader.0.18.2-launcher.1.1.0.jar $(JEXTRA)

purpur:
	java $(JFLAGS) -jar ./servers/purpur-1.21.11-2538.jar $(JEXTRA)

package.7z: $(MINECRAFT_DEPS) $(WORLD_DEPS) $(EXTENSIONS_DEPS)
	7z a -mx=9 -ms=on -v99m $@ $^

unpack:
	7z x package.7z.001
