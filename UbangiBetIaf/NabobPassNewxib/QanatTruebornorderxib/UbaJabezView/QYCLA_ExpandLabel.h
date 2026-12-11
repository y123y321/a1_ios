
#import "YYLabel.h"
#import <UIKit/UIKit.h>
NS_ASSUME_NONNULL_BEGIN

typedef void(^ExpandLabelHeightBlock)(CGFloat height);

typedef void(^ExpandLabelClickBlock)(void);

@interface QYCLA_ExpandLabel : YYLabel




- (void)setExpandAtt:(NSString *)text YYLabelW:(CGFloat)YYLabelW MaxLineNum:(NSInteger)maxLineNum font:(UIFont*)font color:(UIColor *)color LineSpace:(CGFloat)qyParm_lineSpace;





@property (nonatomic, assign) BOOL qyParm_isExpand;




@property (nonatomic, copy) ExpandLabelHeightBlock block;



@property (nonatomic, copy) ExpandLabelClickBlock qyParm_clickBlock;
@end

NS_ASSUME_NONNULL_END
