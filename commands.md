# Common commands

## Flashing to this specific board test

```
west build -p -b sam_v71_xult/samv71q21b zephyr/samples/basic/blinky
west flash
```

## Flashing empty


```
west build -p -b sam_v71_xult/samv71q21b zephyr/samples/basic/minimal
```

## Compiling to SAM for project

```
west build -p -b sam_v71_xult/samv71q21b APP/CDH_App
```

## Compiling to SAM with MOCK flag

```
west build -b sam_v71_xult/samv71q21b APP/CDH_App -DCMAKE_C_FLAGS=-DMOCK_ADCS
```

## ENv var to include when building

```sh
export DOTNET_SYSTEM_GLOBALIZATION_INVARIANT=1
```

## To flash to board

```sh
sudo -E env PATH="$PATH" west flash
```

## To read print statements from board

```sh
sudo picocom -b 115200 /dev/ttyACM0
```
