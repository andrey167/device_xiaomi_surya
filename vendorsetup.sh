git clone --depth 1 --branch non-ksu https://github.com/andrey167/kernel_xiaomi_surya-msm.git kernel/xiaomi/surya
git clone --depth 1 --branch lineage-23.2 https://github.com/andrey167/proprietary_vendor_xiaomi_surya.git vendor/xiaomi/surya
git clone --depth 1 --branch 16.2 https://github.com/arshad-jamil33/device_xiaomi_miuicamera-surya.git device/xiaomi/miuicamera-surya
git clone --depth 1 --branch 16.2 https://github.com/arshad-jamil33/vendor_xiaomi_miuicamera-surya.git vendor/xiaomi/miuicamera-surya
git clone https://github.com/andrey167/hardware_dolby hardware/dolby 
git clone --depth 1 --branch lineage-23.2 https://github.com/LineageOS/android_hardware_xiaomi.git hardware/xiaomi

LunarisRu_URL="https://github.com/andrey167/LunarisRu.git"
LunarisRu_DIR="$(pwd)/.LunarisRu_tmp"

rm -rf "$LunarisRu_DIR"
git clone --depth=1 "$LunarisRu_URL" "$LunarisRu_DIR" || {
    echo "ERROR: Failed to clone LunarisRu!"
    rm -rf "$LunarisRu_DIR"
    exit 1
}

cp -af "$LunarisRu_DIR/." "$(pwd)/"

rm -rf "$LunarisRu_DIR"