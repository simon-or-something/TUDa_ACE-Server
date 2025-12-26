-include commit
SERVER_NAME := ./servers/purpur-1.21.11-2538.jar
WORLD := ace-smp3
HEAP_MAX := 4G
HEAP_MIN := 3G

JFLAGS := -Xms$(HEAP_MIN) -Xmx$(HEAP_MAX)
JEXTRA := nogui

MINECRAFT_DEPS := cache config libraries logs banned-ips.json banned-players.json bukkit.yml commands.yml eula.txt help.yml ops.json permissions.yml purpur.yml README.md server-icon.png server.properties spigot.yml usercache.json version_history.json whitelist.json .console_history
WORLD_DEPS := $(wildcard $(WORLD)*)
EXTENSIONS_DEPS := mods plugins servers versions

.PHONY: run fabric purpur

all: run
backup: clear package.7z incr git

run: $(SERVER_NAME)
	@bash -c '\
	set -e; \
	trap "kill 0" INT TERM; \
	playit > /dev/null & \
	java $(JFLAGS) -jar $(SERVER_NAME) nogui; \
	wait \
	'

fabric:
	java $(JFLAGS) -jar ./servers/fabric-server-mc.1.21.11-loader.0.18.2-launcher.1.1.0.jar $(JEXTRA)

purpur:
	java $(JFLAGS) -jar ./servers/purpur-1.21.11-2538.jar $(JEXTRA)

package.7z: $(MINECRAFT_DEPS) $(WORLD_DEPS) $(EXTENSIONS_DEPS)
	7z a -mx=9 -ms=on -v99m $@ $^

clear:
	rm -rf package.7z*

unpack:
	7z x package.7z.001

git:
	git add -A
	git commit -am "$(shell cat commit)"
	git push

incr:
	echo "COMMIT="$$(( $(COMMIT) + 1 )) > commit
