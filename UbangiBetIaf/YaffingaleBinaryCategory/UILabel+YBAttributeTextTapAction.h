
#import <UIKit/UIKit.h>

@protocol YBAttributeTapActionDelegate <NSObject>
@optional



- (void)qyFunc_attributeTapReturnString:(NSString *)string
                              range:(NSRange)range
                              index:(NSInteger)index;
@end

@interface YBAttributeModel : NSObject

@property (nonatomic, copy) NSString *qyParm_str;

@property (nonatomic, assign) NSRange range;

@end





@interface UILabel (YBAttributeTextTapAction)




@property (nonatomic, assign) BOOL qyParm_enabledTapEffect;




- (void)qyFunc_addAttributeTapActionWithStrings:(NSArray <NSString *> *)strings
                                 tapClicked:(void (^) (NSString *string , NSRange range , NSInteger index))tapClick;




- (void)qyFunc_addAttributeTapActionWithStrings:(NSArray <NSString *> *)strings
                                   delegate:(id <YBAttributeTapActionDelegate> )delegate;

@end

