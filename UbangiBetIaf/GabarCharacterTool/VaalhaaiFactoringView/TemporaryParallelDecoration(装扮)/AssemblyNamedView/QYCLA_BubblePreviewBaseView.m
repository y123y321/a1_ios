
#import "QYCLA_BubblePreviewBaseView.h"
#import "QYCLA_CZHFileTool.h"
#import "QYCLA_BubbleView.h"
@interface YZEBubblePreviewBaseModel : NSObject

@property (nonatomic, copy) NSString *title;
@property (nonatomic, strong) QYCLA_DecorationBaseModel *qyParm_baseModel;

@end

@implementation YZEBubblePreviewBaseModel



@end

@interface YZEBubblePreviewBaseCell : UITableViewCell

@property (nonatomic, weak) UIImageView *qyParm_avatarImageView;
@property (nonatomic, weak) QYCLA_BubbleView *qyParm_bubbleView;
@property (nonatomic, weak) UILabel *qyParm_contentLabel;
@property (nonatomic, strong) YZEBubblePreviewBaseModel *model;
@end

@implementation YZEBubblePreviewBaseCell

static NSString *const reuseId = @"YZEBubblePreviewBaseCell";
+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    YZEBubblePreviewBaseCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[YZEBubblePreviewBaseCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    
    return cell;
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        self.backgroundColor = kColor(0xffffff);
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        self.userInteractionEnabled = NO;
        [self qyFunc_setUpCell];
    }
    return self;
}

- (void)qyFunc_setUpCell {
    
    UIImageView *qyParm_avatarImageView = [[UIImageView alloc] init];
    qyParm_avatarImageView.contentMode = UIViewContentModeScaleAspectFill;
    [self.contentView addSubview:qyParm_avatarImageView];
    self.qyParm_avatarImageView = qyParm_avatarImageView;
    
    
    QYCLA_BubbleView *qyParm_bubbleView = [[QYCLA_BubbleView alloc] init];
    [self.contentView addSubview:qyParm_bubbleView];
    self.qyParm_bubbleView = qyParm_bubbleView;
    
    UILabel *qyParm_contentLabel = [[UILabel alloc] init];
    qyParm_contentLabel.textColor = kColor(0xffffff);
    qyParm_contentLabel.font = kGlobelRegularFont(18);
    [qyParm_bubbleView addSubview:qyParm_contentLabel];
    self.qyParm_contentLabel = qyParm_contentLabel;
    

}

- (void)qyFunc_setCellDataWithModel:(YZEBubblePreviewBaseModel *)model {
    self.model = model;
    
    [self.qyParm_avatarImageView qyFunc_setImageWithUrl:[QYCLA_UserDefaults qyFunc_getUserModel].user_avatar];
    
    self.qyParm_contentLabel.text = model.title;

    [self.qyParm_bubbleView qyFunc_setViewDataWithBubbleId:model.qyParm_baseModel.ornament_id bubbleUrl:model.qyParm_baseModel.ornament_source qyParm_gifModel:model.qyParm_baseModel.bobble_gif_list];
    
    [self setNeedsLayout];
    [self layoutIfNeeded];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat avatarImageViewW = kScaleWidth(55);
    CGFloat avatarImageViewH = kScaleWidth(55);
    CGFloat avatarImageViewX = kScaleWidth(20);
    CGFloat avatarImageViewY = (self.height - avatarImageViewH) * 0.5;
    self.qyParm_avatarImageView.frame = CGRectMake(avatarImageViewX, avatarImageViewY, avatarImageViewW, avatarImageViewH);
    [self.qyParm_avatarImageView qyFunc_cornerAllCornersWithCornerRadius:avatarImageViewH * 0.5];
    
    CGSize contentSize = [self.qyParm_contentLabel.text qyFunc_sizeWithFont:self.qyParm_contentLabel.font maxW:kScaleWidth(110)];
    
    CGFloat contentLabelX = kScaleWidth(18) + kScaleWidth(10);
    CGFloat contentLabelY = kScaleWidth(12) + kScaleWidth(10);
    CGFloat contentLabelW = contentSize.width;
    CGFloat contentLabelH = contentSize.height;
    self.qyParm_contentLabel.frame = CGRectMake(contentLabelX, contentLabelY, contentLabelW, contentLabelH);
    
    CGFloat bubbleImageViewX = self.qyParm_avatarImageView.right + kScaleWidth(13);
    CGFloat bubbleImageViewY = avatarImageViewY;
    CGFloat bubbleImageViewW = self.qyParm_contentLabel.right + contentLabelX;
    CGFloat bubbleImageViewH = self.qyParm_contentLabel.bottom + contentLabelY;
    self.qyParm_bubbleView.frame = CGRectMake(bubbleImageViewX, bubbleImageViewY, bubbleImageViewW, bubbleImageViewH);
    

}

@end

@interface QYCLA_BubblePreviewBaseView ()<UITableViewDataSource>

@property (nonatomic, weak) UITableView *tableView;
@property (nonatomic, strong) NSArray *datasourceArray;

@end

@implementation QYCLA_BubblePreviewBaseView

- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    
    
    
    
    UITableView *tableView = [[UITableView alloc] init];
    tableView.bounces = NO;
    tableView.dataSource = self;
    tableView.rowHeight = kScaleWidth(90);
    tableView.backgroundColor = kColor(0xffffff);
    [tableView qyFunc_contentInsetAdjustmentBehavior];
    tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    [self.containerView insertSubview:tableView belowSubview:self.qyParm_previewLabel];
    self.tableView = tableView;
}

- (void)qyFunc_operation {
    
    
    
}

- (void)qyFunc_previewWithModel:(QYCLA_DecorationBaseModel *)model {
    [super qyFunc_previewWithModel:model];
    YZEBubblePreviewBaseModel *model1 = [[YZEBubblePreviewBaseModel alloc] init];
    model1.title = @"你好";
    model1.qyParm_baseModel = model;
    
    YZEBubblePreviewBaseModel *model2 = [[YZEBubblePreviewBaseModel alloc] init];
    model2.title = @"很高兴认识你";
    model2.qyParm_baseModel = model;
    
    self.datasourceArray = @[model1, model2];
    
    [self.tableView reloadData];
    
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.datasourceArray.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    YZEBubblePreviewBaseCell *cell = [YZEBubblePreviewBaseCell qyFunc_cellWithTableView:tableView];
    
    [cell qyFunc_setCellDataWithModel:self.datasourceArray[indexPath.row]];
    
    return cell;
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat tableViewH = kScaleWidth(180);
    CGFloat tableViewX = 0;
    CGFloat tableViewY = (self.qyParm_operationButton.top - tableViewH) * 0.5;
    CGFloat tableViewW = self.containerView.width;
    self.tableView.frame = CGRectMake(tableViewX, tableViewY, tableViewW, tableViewH);
    
}

@end
