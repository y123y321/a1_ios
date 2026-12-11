
#import "QYCLA_YZESkillSharingGroupCell.h"
#import "WHC_AutoLayout.h"

@implementation QYCLA_YZESkillSharingGroupCell

- (void)awakeFromNib {
    [super awakeFromNib];
    self.backgroundColor = [UIColor whiteColor];
    
    self.icon.whc_Size(50, 50);
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.01 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [self.icon qyFunc_cornerAllCornersWithCornerRadius:self.icon.height/2];
    });
}

- (void)layoutSubviews{
    [super layoutSubviews];
}
@end
