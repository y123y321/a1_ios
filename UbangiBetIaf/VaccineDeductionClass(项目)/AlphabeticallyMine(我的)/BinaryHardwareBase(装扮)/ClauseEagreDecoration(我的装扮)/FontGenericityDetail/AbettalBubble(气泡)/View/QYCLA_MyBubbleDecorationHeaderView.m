
#import "QYCLA_MyBubbleDecorationHeaderView.h"
#import "QYCLA_BubbleView.h"
@interface QYCLA_MyBubbleDecorationHeaderView ()
@property (nonatomic, weak) QYCLA_BubbleView *qyParm_bubbleView;
@property (nonatomic, weak) UILabel *qyParm_contentLabel;
@property (nonatomic, strong) QYCLA_MyDecorationBaseModel *model;
@end

@implementation QYCLA_MyBubbleDecorationHeaderView

- (QYCLA_BubbleView *)extracted {
    QYCLA_BubbleView *qyParm_bubbleView = [[QYCLA_BubbleView alloc] init];
    return qyParm_bubbleView;
}

- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    
    [self qyFunc_setTitle:@"我的气泡"];
    
    QYCLA_BubbleView * qyParm_bubbleView = [self extracted];
    [self.containerView addSubview:qyParm_bubbleView];
    self.qyParm_bubbleView = qyParm_bubbleView;
    
    UILabel *qyParm_contentLabel = [[UILabel alloc] init];
    qyParm_contentLabel.text = kHMD("           ");

    qyParm_contentLabel.textColor = kColor(0xffffff);
    qyParm_contentLabel.font = kGlobelRegularFont(18);
    [qyParm_bubbleView addSubview:qyParm_contentLabel];
    self.qyParm_contentLabel = qyParm_contentLabel;
    
   
}

- (void)qyFunc_setViewDataWithModel:(QYCLA_MyDecorationBaseModel *)model {
    self.model = model;
    self.qyParm_bubbleView.qyParm_isSelf = true;
    [self.qyParm_bubbleView qyFunc_setViewDataWithBubbleId:model.ornament_id bubbleUrl:model.ornament_source qyParm_gifModel:model.bobble_gif_list];
      

    [self setNeedsLayout];
    [self layoutIfNeeded];
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
 
    
    CGSize contentSize = [self.qyParm_contentLabel.text qyFunc_sizeWithFont:self.qyParm_contentLabel.font maxW:kScaleWidth(110)];
    
    CGFloat contentLabelX = kScaleWidth(28);
    CGFloat contentLabelY = kScaleWidth(22);
    CGFloat contentLabelW = contentSize.width;
    CGFloat contentLabelH = contentSize.height;
    self.qyParm_contentLabel.frame = CGRectMake(contentLabelX, contentLabelY, contentLabelW, contentLabelH);
    
    CGFloat bubbleImageViewW = self.qyParm_contentLabel.right + contentLabelX;
    CGFloat bubbleImageViewH = self.qyParm_contentLabel.bottom + contentLabelY;
    CGFloat bubbleImageViewX = (self.containerView.width - bubbleImageViewW) * 0.5;
    CGFloat bubbleImageViewY = (self.containerView.height - bubbleImageViewH) * 0.5;
    
    self.qyParm_bubbleView.frame = CGRectMake(bubbleImageViewX, bubbleImageViewY, bubbleImageViewW, bubbleImageViewH);
    
    
    
}

@end
