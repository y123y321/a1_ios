
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_RestrictionInput : NSObject

+ (void)qyFunc_restrictionInputTextField:(UITextField *)inputClass maxNumber:(NSInteger)maxNumber showView:(UIView *)showView showErrorMessage:(NSString *)errorMessage;

+ (void)qyFunc_restrictionInputTextView:(UITextView *)inputClass maxNumber:(NSInteger)maxNumber showView:(UIView *)showView showErrorMessage:(NSString *)errorMessage;

+ (BOOL)isInputRuleAndBlank:(NSString *)qyParm_str;

@end

NS_ASSUME_NONNULL_END
