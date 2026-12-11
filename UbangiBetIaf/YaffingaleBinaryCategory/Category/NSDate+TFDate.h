//
//  NSDate+TFDate.h
//  MoviePlayer
//
//  Created by Cat King之王 on 2021/5/14.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface NSDate (TFDate)
//获取当前的时间戳
+(NSString *)getNowTimeTimestamp;

//获取当前的毫秒时间戳
+(NSString *)getNowTimeMillSeconde;
/**
*  字符串转NSDate
*
*  @param timeStr 字符串时间
*  @param format  转化格式 如yyyy-MM-dd HH:mm:ss,即2015-07-15 15:00:00
*
*  @return 返回NSDate
*/
+ (NSDate *)dateFromString:(NSString *)timeStr
                    format:(NSString *)format;

/// 获取格式化的日期字符串
/// @param format 转化格式 如yyyy-MM-dd HH:mm:ss,即2015-07-15 15:00:00
- (NSString *)dateWithFormat:(NSString *)format;

/**
 *  NSDate转时间戳
 *
 *  @param date 字符串时间
 *
 *  @return 返回时间戳
 */
+ (NSInteger)cTimestampFromDate:(NSDate *)date;

/**
 *  字符串转时间戳
 *
 *  @param timeStr 字符串时间
 *  @param format  转化格式 如yyyy-MM-dd HH:mm:ss,即2015-07-15 15:00:00
 *
 *  @return 返回时间戳的字符串
 */
+(NSInteger)cTimestampFromString:(NSString *)timeStr
                          format:(NSString *)format;


/**
 *  时间戳转字符串
 *
 *  @param timeStamp 时间戳
 *  @param format    转化格式 如yyyy-MM-dd HH:mm:ss,即2015-07-15 15:00:00
 *
 *  @return 返回字符串格式时间
 */
+ (NSString *)dateStrFromCstampTime:(NSInteger)timeStamp
                     withDateFormat:(NSString *)format;

/**
 *  NSDate转字符串
 *
 *  @param date   NSDate时间
 *  @param format 转化格式 如yyyy-MM-dd HH:mm:ss,即2015-07-15 15:00:00
 *
 *  @return 返回字符串格式时间
 */
+ (NSString *)datestrFromDate:(NSDate *)date
               withDateFormat:(NSString *)format;

/// 获取当前年份
- (NSString *)getYear;

/// 获取当前月份
- (NSString *)getMonth;

/// 获取当前天（几号）
- (NSString *)getDay;

// 获取当前的 小时
-(NSString *)getHouse;


-(NSString *)getMine;
-(NSString *)getSecond;
    
/// 获取当前日期，形式"yyyy-MM-dd"
//- (NSString *)getCurrentDate;

/// 获取当前星期几
- (nullable NSString *)getWeekday;

- (BOOL)isToday;

- (BOOL)isToday:(NSDate *)aDate;

- (BOOL)isTomorrow;

- (BOOL)isYesterday;

- (BOOL)isThisYear;

+ (NSDate *)dateTomorrow;

+ (NSDate *)dateYesterday;

/**
 聊天时间转换器，非常好用（调用此方法）
 
 @param TimeInterval 时间，传入毫秒，里面自动转为秒（double类型）
 @return 时间字符串
 */
+(NSString *)getMessageDateStringFromTime:(NSDate *)date;

//查询一个月第一天和最后一天
+ (NSArray *)getMonthFirstAndLastDayWith:(NSString *)dateStr;

@end

NS_ASSUME_NONNULL_END
