import Foundation

func clockAngle(hour: Int, minute: Int) -> Double {
    print("Hour:", hour, "Minute:", minute)
    guard hour >= 0, hour <= 23, minute >= 0, minute <= 59 else { return 0.0 }

    let hourTruncatingRemainder = Double(hour).truncatingRemainder(dividingBy: 12)
    let hourAngle: Double = 30 * hourTruncatingRemainder + 0.5 * Double(minute)
    let minuteAngle: Double = 6 * Double(minute)

    let hourToMinuteAngle: Double = abs(minuteAngle - hourAngle)
    let minuteToHourAngle: Double = abs(hourAngle - minuteAngle)

    print("Hour Angle:", hourAngle, "Minute Angle", minuteAngle)
    let bestAngle: Double = min(hourToMinuteAngle, minuteToHourAngle)

    print("Best Angle:", bestAngle)
    return bestAngle
}

// --- Do not modify below this line ---
if let line = readLine() {
    let parts = line.split(separator: " ").compactMap { Int($0) }
    if parts.count >= 2 {
        let result = clockAngle(hour: parts[0], minute: parts[1])
        // Formats whole numbers without ".0" (e.g., 75) and keeps decimals (e.g., 157.5)
        if result.truncatingRemainder(dividingBy: 1) == 0 {
            print(Int(result))
        } else {
            print(result)
        }
    }
}


_ = clockAngle(hour: 12, minute: 0)
_ = clockAngle(hour: 3, minute: 30)
_ = clockAngle(hour: 15, minute: 45)

///    12
/// 9      3
///     6

// 360 / 6 = 60
