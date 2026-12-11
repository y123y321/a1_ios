
#import <UIKit/UIKit.h>

@interface QYCLA_CZHDatePickerView : UIView





+ (instancetype)sharePickerViewWithCurrentDate:(NSString *)qyParm_currentDate DateBlock:(void(^)(NSString *dateString, NSString *zodiac))qyParm_dateBlock;




@end
