-- Migration 009: LoRaWAN speed and signal, as The Things Network measured them
-- (empty for every other kind of reading; not part of the signed reading)

ALTER TABLE wesense.sensor_readings
    ADD COLUMN IF NOT EXISTS lora_spreading_factor Nullable(UInt8),
    ADD COLUMN IF NOT EXISTS lora_rssi Nullable(Int16),
    ADD COLUMN IF NOT EXISTS lora_snr Nullable(Float32);
