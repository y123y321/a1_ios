//
//  QYCLA_PrivateChatRedCell.m
//  QYPUCT
//
//  Created by xgy on 31/10/2023.
//  Copyright © 2023 xuegao. All rights reserved.
//

#import "QYCLA_PrivateChatRedCell.h"


@interface QYCLA_PrivateChatRedCell ()

@property (nonatomic, weak) UIView *qyParm_contentView;

@property (nonatomic, weak) UILabel *qyParm_contentLabel;
@property (nonatomic, weak) UILabel *qyParm_coinLabel;
@property (nonatomic, weak) UIImageView *qyParm_giftImageView;
@property (nonatomic, strong) QYCLA_PrivateChatRedLayout *layout;

@end


static NSString * const reuseId = @"QYCLA_PrivateChatRedCell";
@implementation QYCLA_PrivateChatRedCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView  {
    QYCLA_PrivateChatRedCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_PrivateChatRedCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    
    return cell;
}

- (void)qyFunc_setUpCell {
    [super qyFunc_setUpCell];
    
    UIView *contView = [UIView new];
    self.qyParm_contentView = contView;
    [self.contentView addSubview:contView];
    contView.backgroundColor = [UIColor whiteColor];
    contView.layer.cornerRadius = 8;
    
    UILabel *qyParm_giftLabel = [[UILabel alloc] init];
    qyParm_giftLabel.textColor = kTitleColor222;
    qyParm_giftLabel.font = kGlobelRegularFont(13);
    [contView addSubview:qyParm_giftLabel];
    self.qyParm_contentLabel = qyParm_giftLabel;
    
    
    UILabel *qyParm_expLabel = [[UILabel alloc] init];
    qyParm_expLabel.textColor = kColor(0xffffff);
    qyParm_expLabel.font = kGlobelRegularFont(13);
    [contView addSubview:qyParm_expLabel];
    self.qyParm_coinLabel = qyParm_expLabel;
    
    
    UIImageView *qyParm_giftImageView = [[UIImageView alloc]initWithImage:[QYCLA_Image qyFunc_imageNamed:kHMD("room_message_redbag_icon")]];
    [contView addSubview:qyParm_giftImageView];
    self.qyParm_giftImageView = qyParm_giftImageView;
}


- (void)qyFunc_setCellDataWithLayout:(QYCLA_PrivateChatDetailBaseLayout *)layout {

    self.layout = (QYCLA_PrivateChatRedLayout *)layout;
    [super qyFunc_setCellDataWithLayout:layout];


    self.qyParm_contentLabel.text = self.layout.qyParm_giftString;

    NSMutableAttributedString *attr = [QYCLA_YZEGlobalTool qyFunc_markString:layout.qyParm_isSendBySelf?@"已送出 ":@"已到账 " color:kGreenColor font:kGlobelRegularFont(11)];
    [attr appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:self.layout.qyParm_expString color:kTitleColor222 font:kGlobelRegularFont(13)]];

    [attr yy_appendString:@" "];
    
    UIImage *image = kIMAGEMake(@"coin_icon");
    NSTextAttachment *qyParm_attach = [[NSTextAttachment alloc] init];
    qyParm_attach.bounds = CGRectMake(0, -3, kScaleWidth(15), kScaleWidth(15));
    qyParm_attach.image = image;
    NSAttributedString * imageStr = [NSAttributedString attributedStringWithAttachment:qyParm_attach];

    [attr appendAttributedString:imageStr];
    
    self.qyParm_coinLabel.attributedText = attr;

    
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.qyParm_contentView.frame = self.layout.qyParm_redpViewLayout;
    
    self.qyParm_contentLabel.frame = self.layout.qyParm_giftLabelLayout;
    
    self.qyParm_coinLabel.frame = self.layout.qyParm_expLabelLayout;
    
    self.qyParm_giftImageView.frame = self.layout.qyParm_giftImageViewLayout;
    
}
@end

