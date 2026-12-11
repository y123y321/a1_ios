//
//  QYCLA_HNZoneTopicListCell.m
//  QYPUCT
//
//  Created by xgy on 16/12/2023.
//  Copyright © 2023 xuegao. All rights reserved.
//

#import "QYCLA_HNZoneTopicListCell.h"
#import "QYCLA_TagViewModel.h"
#import "WHC_AutoLayout.h"

@interface QYCLA_HNZoneTopicListCell()


@property (strong, nonatomic) UIImageView *qyParm_iconImgView;


@property (strong, nonatomic) UILabel *titleLabel;
@property (strong, nonatomic) UILabel *qyParm_descLab;

@property (strong, nonatomic) UILabel *countLab;

@end

static NSString *const reuseId = @"QYCLA_HNZoneTopicListCell";
@implementation QYCLA_HNZoneTopicListCell


+ (instancetype)qyFunc_createCellWithTableView:(UITableView *)tableView {
    QYCLA_HNZoneTopicListCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_HNZoneTopicListCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    
    return cell;
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        self.backgroundColor = [UIColor clearColor];

        [self setupView];
    }
    return self;
}

- (void)setupView {
    
    self.contentView.backgroundColor = [UIColor clearColor];
    
    UIView *contentBgView = [[UIView alloc] init];
//    contentBgView.backgroundColor = kColor(0xF4F5FA);
    [self.contentView addSubview:contentBgView];
    
    self.qyParm_iconImgView = [[UIImageView alloc] init];
    self.qyParm_iconImgView.contentMode = UIViewContentModeScaleAspectFill;
    self.qyParm_iconImgView.backgroundColor = kBackgroundColor;
    [contentBgView addSubview:self.qyParm_iconImgView];
    
    
    self.titleLabel = [[UILabel alloc] init];
    self.titleLabel.textColor = kTitleColor222;
    self.titleLabel.font = kGlobelSemiboldFont(18);
    [contentBgView addSubview:self.titleLabel];
    
    self.qyParm_descLab = [[UILabel alloc] init];
    self.qyParm_descLab.numberOfLines = 0;
    self.qyParm_descLab.textColor = kTitleColor666;
    self.qyParm_descLab.font = kGlobelRegularFont(12);
    [contentBgView addSubview:self.qyParm_descLab];
    
    
    UILabel *countLab = [UILabel newLabByColor:UIColor.whiteColor font:kGlobelRegularFont(12)];
    self.countLab = countLab;
    [self.qyParm_iconImgView addSubview:countLab];
    countLab.backgroundColor = kRGBColor(0x000000, 0.3);
    countLab.layer.cornerRadius = 12;
    countLab.layer.masksToBounds = true;
    
    
    UILabel *line = [UILabel new];
    line.backgroundColor = [UIColor clearColor];
    [contentBgView addSubview:line];
    
    
    
    self.titleLabel.whc_LeftSpace(kMargin15).whc_TopSpace(kMargin16);
    self.qyParm_descLab.whc_LeftSpace(kMargin15).whc_TopSpaceToView(6,     self.titleLabel).whc_RightSpace(kMargin15).whc_HeightAuto();
    self.qyParm_iconImgView.whc_Size(kScaleWidth(345), kScaleWidth(148)).whc_TopSpaceToView(10, self.qyParm_descLab).whc_CenterX(0);
    
    countLab.whc_WidthAuto().whc_Height(23).whc_RightSpace(8).whc_BottomSpace(8);
    
    line.whc_Size(kScaleWidth(345), 1).whc_CenterX(0).whc_TopSpaceToView(10, self.qyParm_iconImgView);
    
    contentBgView.whc_TopSpace(0).whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpaceEqualViewOffset(line, -5);
    [self.qyParm_iconImgView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(10)];
}

- (void)setModel:(XZTagModel *)model {
    _model = model;
    [self.qyParm_iconImgView qyFunc_setImageWithUrl:model.short_posts_tag_bg_image];
    self.titleLabel.text = kstrForMat(@"#", model.short_posts_tag_text);
    self.qyParm_descLab.text = model.short_posts_word;
    self.countLab.text = [NSString stringWithFormat:@"  %@条内容  ",model.short_posts_num];
    
}


@end

