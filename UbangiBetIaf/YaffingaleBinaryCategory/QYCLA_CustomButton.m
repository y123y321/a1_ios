
#import "QYCLA_CustomButton.h"

@implementation QYCLA_CustomButton



- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    if (self.qyParm_customType == YZECustomTypeTitleLeftImageRightLeft) {
        
        self.titleLabel.left = self.start;
        
        self.imageView.left = self.titleLabel.right + self.margin;
        
    } else if (self.qyParm_customType == YZECustomTypeTitleLeftImageRightCenter) {
        
        CGFloat totalWidth = self.imageView.width + self.titleLabel.width + self.margin;
        
        self.titleLabel.left = (self.width - totalWidth) * 0.5;
        
        self.imageView.left = self.titleLabel.right + self.margin;
        
    } else if (self.qyParm_customType == YZECustomTypeTitleLeftImageRightRight) {
        
        self.imageView.right = self.width - self.start;
        
        self.titleLabel.right = self.imageView.left - self.margin;
        
        
    } else if (self.qyParm_customType == YZECustomTypeTitleRightImageLeftLeft) {
        
        self.imageView.left = self.start;
        
        self.titleLabel.left = self.imageView.right + self.margin;
        
        self.titleLabel.width = self.width - self.titleLabel.left;
        
    } else if (self.qyParm_customType == YZECustomTypeTitleRightImageLeftCenter) {
        
        CGFloat totalWidth = self.imageView.width + self.titleLabel.width + self.margin;
        
        self.imageView.left = (self.width - totalWidth) * 0.5;
        
        self.titleLabel.left = self.imageView.right + self.margin;
        
    } else if (self.qyParm_customType == YZECustomTypeTitleRightImageLeftRight) {
        
        self.titleLabel.right = self.width - self.start;
        
        self.imageView.right = self.titleLabel.left - self.margin;
        
    } else if (self.qyParm_customType == YZECustomTypeTitleTopImageBottomTop) {
        
        self.titleLabel.top = self.start;
        
        
        self.imageView.top = self.titleLabel.bottom + self.margin;
        
        self.imageView.centerX = self.width * 0.5;
        
        self.titleLabel.left = 0;
        self.titleLabel.width = self.width;
        self.titleLabel.textAlignment = NSTextAlignmentCenter;
        
    } else if (self.qyParm_customType == YZECustomTypeTitleTopImageBottomCenter) {
        
        CGFloat totalHeight = self.imageView.height + self.titleLabel.height + self.margin;
        
        self.titleLabel.top = (self.height - totalHeight) * 0.5;
        
        self.imageView.top = self.titleLabel.bottom + self.margin;
        
        self.imageView.centerX = self.width * 0.5;
        
        self.titleLabel.left = 0;
        self.titleLabel.width = self.width;
        self.titleLabel.textAlignment = NSTextAlignmentCenter;
        
    } else if (self.qyParm_customType == YZECustomTypeTitleTopImageBottomBottom) {
        
        
        self.imageView.bottom = self.height - self.start;
        
        self.titleLabel.bottom = self.imageView.top - self.margin;
        
        self.imageView.centerX = self.width * 0.5;
        
        self.titleLabel.left = 0;
        self.titleLabel.width = self.width;
        self.titleLabel.textAlignment = NSTextAlignmentCenter;
        
    } else if (self.qyParm_customType == YZECustomTypeTitleBottomImageTopTop) {
        
        self.imageView.top = self.start;
        
        
        self.titleLabel.top = self.imageView.bottom + self.margin;
        
        self.imageView.centerX = self.width * 0.5;
        
        self.titleLabel.left = 0;
        self.titleLabel.width = self.width;
        self.titleLabel.textAlignment = NSTextAlignmentCenter;
        
    } else if (self.qyParm_customType == YZECustomTypeTitleBottomImageTopCenter) {
        
        CGFloat totalHeight = self.imageView.height + self.titleLabel.height + self.margin;
        
        self.imageView.top = (self.height - totalHeight) * 0.5;
        
        self.titleLabel.top = self.imageView.bottom + self.margin;
        
        self.imageView.centerX = self.width * 0.5;
        
        self.titleLabel.left = 0;
        self.titleLabel.width = self.width;
        self.titleLabel.textAlignment = NSTextAlignmentCenter;
    } else if (self.qyParm_customType == YZECustomTypeTitleBottomImageTopBottom) {
        
        self.titleLabel.bottom = self.height - self.start;
        
        self.imageView.bottom = self.titleLabel.top - self.margin;
        
        self.imageView.centerX = self.width * 0.5;
        
        self.titleLabel.left = 0;
        self.titleLabel.width = self.width;
        self.titleLabel.textAlignment = NSTextAlignmentCenter;
    }
    
    
    
    
}


+ (QYCLA_CustomButton *)newBtnByPram:(UIColor*)color font:(UIFont*)font title:(NSString *)str{
    QYCLA_CustomButton *lab = [QYCLA_CustomButton new];
    [lab setTitleColor:color forState:UIControlStateNormal];
    [lab.titleLabel setFont:font];
    [lab setTitle:str forState:UIControlStateNormal];
    return lab;
}

@end
