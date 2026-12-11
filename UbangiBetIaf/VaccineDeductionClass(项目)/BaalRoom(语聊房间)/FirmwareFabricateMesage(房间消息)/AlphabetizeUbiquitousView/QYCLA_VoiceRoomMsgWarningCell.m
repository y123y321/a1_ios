
#import "QYCLA_VoiceRoomMsgWarningCell.h"
#import "WHC_AutoLayout.h"


@interface QYCLA_VoiceRoomMsgWarningCell()

@property(nonatomic, weak) UIView *bgView;

@end


@implementation QYCLA_VoiceRoomMsgWarningCell

static NSString *const reuseId = @"QYCLA_VoiceRoomMsgWarningCell";

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    
    QYCLA_VoiceRoomMsgWarningCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_VoiceRoomMsgWarningCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    return cell;
}


- (void)qyFunc_setUpCell {
    
    UIView *view = [UIView new];
    view.backgroundColor = kRed2Color;
    
    UIImageView *img1 = [[UIImageView alloc]initWithImage:[kIMAGEMake(kHMD("icon_jinggao"))kkkimageWithTintColor:kWhiteColor]];

    [view addSubview:img1];
    img1.whc_SizeWH(kScaleWidth(13)).whc_LeftSpace(kScaleWidth(4)).whc_CenterY(0);
    UILabel *lab1 = [UILabel newLabByColor:kWhiteColor font:kGlobelMediumFont(10)];
    lab1.text = @"内容违规，发送失败";
    [view addSubview:lab1];
    lab1.whc_CenterY(0).whc_LeftSpaceToView(2, img1).whc_WidthAuto();
    lab1.tag = 999;
    [self.contentView addSubview:view];
    
    self.bgView = view;
}




- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.bgView.frame = CGRectMake(kMargin15, -kScaleWidth(6), CGRectGetMaxX([self.bgView viewWithTag:999].frame)+kScaleWidth(4), kMargin15);
    [self.bgView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(8)];


}


@end
