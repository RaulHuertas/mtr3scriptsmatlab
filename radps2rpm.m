function rpm = radps2rpm(radPerSec)
rpm = radPerSec .* (60 / (2 * pi));
end