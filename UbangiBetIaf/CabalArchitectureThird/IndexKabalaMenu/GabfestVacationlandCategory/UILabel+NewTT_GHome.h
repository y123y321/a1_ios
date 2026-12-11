
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface UILabel (GHome)
@property (nonatomic , strong) NSTextAttachment *qyParm_attach;




- (CGFloat)adaptWithText: (NSString *)text
                 font: (UIFont *)font
             maxWidth: (CGFloat)maxWidth;

- (void)adaptWithText:(NSString *)text
                frame:(CGRect)frame
                 font:(UIFont *)font;





- (void)creatRichTextWithText: (NSString *)text
                        frame: (CGRect)frame
                         font: (UIFont *)font
                    imageName: (NSString *)imageName
                     maxWidth: (CGFloat)maxWidth;

@end

NS_ASSUME_NONNULL_END
