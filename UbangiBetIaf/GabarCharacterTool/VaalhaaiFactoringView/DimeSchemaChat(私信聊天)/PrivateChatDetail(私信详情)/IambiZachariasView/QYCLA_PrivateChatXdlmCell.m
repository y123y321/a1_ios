//
//  QYCLA_PrivateChatXdlmCell.m
//  QYPUCT
//
//  Created by wqw on 2022/3/29.
//  Copyright © 2022 xuegao. All rights reserved.
//

#import "QYCLA_PrivateChatXdlmCell.h"
#import "QYCLA_BubbleView.h"
#import "QYCLA_PrivateChatXdlmLayout.h"
#import "WHC_AutoLayout.h"

@interface QYCLA_PrivateChatXdlmCell()

@property (nonatomic, weak) YYLabel *qyParm_contentLabel;
@property (nonatomic, weak) QYCLA_BubbleView *qyParm_bubbleImageView;

@property (nonatomic, strong) QYCLA_PrivateChatXdlmLayout *layout;

@end

@implementation QYCLA_PrivateChatXdlmCell

static NSString *const reuseId = @"QYCLA_PrivateChatXdlmCell";
+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    QYCLA_PrivateChatXdlmCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_PrivateChatXdlmCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    return cell;
}


- (void)qyFunc_setUpCell {
    [super qyFunc_setUpCell];
    
    QYCLA_BubbleView *qyParm_bubbleImageView = [[QYCLA_BubbleView alloc] init];
    [self.contentView addSubview:qyParm_bubbleImageView];
    self.qyParm_bubbleImageView = qyParm_bubbleImageView;
    
    YYLabel *qyParm_contentLabel = [[YYLabel alloc] init];
    [self.qyParm_bubbleImageView addSubview:qyParm_contentLabel];
    self.qyParm_contentLabel = qyParm_contentLabel;

}

- (void)qyFunc_setCellDataWithLayout:(QYCLA_PrivateChatDetailBaseLayout *)layout {
    self.layout = (QYCLA_PrivateChatXdlmLayout *)layout;
    [super qyFunc_setCellDataWithLayout:layout];
    
    
    
    self.qyParm_contentLabel.textLayout = self.layout.qyParm_contentTextLayout;
    self.qyParm_contentLabel.frame = self.layout.qyParm_contentLabelLayout;


    [self.qyParm_bubbleImageView qyFunc_setViewDataWithImage:self.layout.qyParm_bubbleImage];

}

- (void)layoutSubviews {
    [super layoutSubviews];
    self.qyParm_contentLabel.frame = self.layout.qyParm_contentLabelLayout;
    self.qyParm_bubbleImageView.frame = self.layout.qyParm_bubbleLayout;
}

@end
