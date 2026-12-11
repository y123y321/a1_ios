
#import "QYCLA_TopicListViewCell.h"
#import "WHC_AutoLayout.h"

@interface QYCLA_TopicListViewCell()

@end

@implementation QYCLA_TopicListViewCell
- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        [self setupView];
    }
    return self;
}

- (void)setupView {
    UIView *view = [UIView new];
    self.qyParm_bgView = view;
    [self.contentView addSubview:view];
    [view whc_AutoSize:1 top:1 right:1 bottom:1];
    
    UILabel *lab1 = [UILabel new];
    lab1.textAlignment = NSTextAlignmentCenter;
    lab1.numberOfLines = 0;
    lab1.textColor = kTitleColor222;
    lab1.font = kGlobelMediumFont(14);
    [self.contentView addSubview:lab1];
    self.centerLab = lab1;
    [lab1 whc_AutoSize:kMargin16 top:kMargin16 right:kMargin16 bottom:kMargin16];
    
    UIImageView *img = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("room_topic_select"))];

    [self.contentView addSubview:img];
    self.qyParm_selectIcon = img;
    img.whc_RightSpace(8).whc_BottomSpace(8);
    img.hidden = true;
}

- (void)layoutSubviews{
    [super layoutSubviews];
    [self.qyParm_bgView qyFunc_cornerAllCornersWithCornerRadius:3];
}

@end
