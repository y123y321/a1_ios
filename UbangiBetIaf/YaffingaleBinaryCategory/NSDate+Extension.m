
#import "NSDate+Extension.h"

@implementation NSDate (Extension)



- (BOOL)qyFunc_isThisYear
{
    NSCalendar *calendar = [NSCalendar currentCalendar];
    NSDateComponents *dateCmps = [calendar components:NSCalendarUnitYear fromDate:self];
    NSDateComponents *nowCmps = [calendar components:NSCalendarUnitYear fromDate:[NSDate date]];
    return dateCmps.year == nowCmps.year;
}




- (BOOL)qyFunc_isYesterday
{
    NSDate *now = [NSDate date];
    
    static NSDateFormatter *formatter;
    
    static dispatch_once_t onceToken;
    
    dispatch_once(&onceToken, ^{
        
        formatter = [[NSDateFormatter alloc] init];
        
        formatter.dateFormat = @"yyyy-MM-dd";
    });
    
    NSString *dateStr = [formatter stringFromDate:self];
    NSString *nowStr = [formatter stringFromDate:now];
    
    NSDate *date = [formatter dateFromString:dateStr];
    now = [formatter dateFromString:nowStr];
    
    NSCalendar *calendar = [NSCalendar currentCalendar];
    
    NSCalendarUnit unit = NSCalendarUnitYear | NSCalendarUnitMonth | NSCalendarUnitDay;
    NSDateComponents *cmps = [calendar components:unit fromDate:date toDate:now options:0];
    
    return cmps.year == 0 && cmps.month == 0 && cmps.day == 1;
}




- (BOOL)qyFunc_isToday
{
    NSDate *now = [NSDate date];
    
    static NSDateFormatter *formatter;
    
    static dispatch_once_t onceToken;
    
    dispatch_once(&onceToken, ^{
        
        formatter = [[NSDateFormatter alloc] init];
        
        formatter.dateFormat = @"yyyy-MM-dd";
    });
    
    NSString *dateStr = [formatter stringFromDate:self];
    NSString *nowStr = [formatter stringFromDate:now];
    
    return [dateStr isEqualToString:nowStr];
}

@end
