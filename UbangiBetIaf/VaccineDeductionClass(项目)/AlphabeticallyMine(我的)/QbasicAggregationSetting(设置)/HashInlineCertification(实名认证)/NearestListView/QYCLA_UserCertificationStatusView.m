
#import "QYCLA_UserCertificationStatusView.h"
#import "QYCLA_UserCertificationModel.h"

@interface YZEUserCertificationStatusModel : NSObject

@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) NSString *subTitle;

@end


@implementation YZEUserCertificationStatusModel



@end


@interface YZEUserCertificationStatusCell : UITableViewCell



@end


static NSString * const reuseId = @"YZEUserCertificationStatusCell";
@implementation YZEUserCertificationStatusCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    YZEUserCertificationStatusCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[YZEUserCertificationStatusCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    
    return cell;
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        [self qyFunc_setUpCell];
    }
    return self;
}




- (void)qyFunc_setUpCell {
    
    self.textLabel.textColor = kTitleColor222;
    self.textLabel.font = kGlobelRegularFont(13);
    
    self.detailTextLabel.textColor = kTitleColor222;
    self.detailTextLabel.font = kGlobelRegularFont(13);
    self.detailTextLabel.textAlignment = NSTextAlignmentLeft;
}


- (void)qyFunc_setCellDataWithModel:(YZEUserCertificationStatusModel *)model {
    
    self.textLabel.text = model.title;
    
    self.detailTextLabel.text = model.subTitle;
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.textLabel.left = kScaleWidth(17);
    
    self.detailTextLabel.left = kScaleWidth(88);
    
}

@end


@interface QYCLA_UserCertificationStatusView ()<UITableViewDataSource>
@property (nonatomic, weak) UIView *qyParm_headerView;
@property (nonatomic, weak) UIImageView *qyParm_statusImageView;
@property (nonatomic, weak) UILabel *qyParm_statusLabel;
@property (nonatomic, weak) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, strong) QYCLA_UserCertificationModel *qyParm_certificationModel;
@property (nonatomic, weak) UIButton *qyParm_resubmitButton;

@end

@implementation QYCLA_UserCertificationStatusView

- (instancetype)init {
    
    if (self = [super init]) {
        self.backgroundColor = kColor(0xffffff);
        [self qyFunc_setUpView];
    }
    return self;
}


- (void)qyFunc_setUpView {
    
    UITableView *tableView = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStyleGrouped];
    tableView.rowHeight = kScaleWidth(35);
    tableView.dataSource = self;
    tableView.backgroundColor = kColor(0xffffff);
    tableView.separatorColor = kLineColor;
    [tableView qyFunc_contentInsetAdjustmentBehavior];
    tableView.bounces = NO;
    [self addSubview:tableView];
    self.tableView = tableView;
    
    tableView.tableFooterView = [UIView new];
    
    
    UIView *qyParm_headerView = [[UIView alloc] init];
    tableView.tableHeaderView = qyParm_headerView;
    self.qyParm_headerView = qyParm_headerView;
    
    UIImageView *qyParm_statusImageView = [[UIImageView alloc] init];
    [qyParm_headerView addSubview:qyParm_statusImageView];
    self.qyParm_statusImageView = qyParm_statusImageView;
    
    
    UILabel *qyParm_statusLabel = [[UILabel alloc] init];
    qyParm_statusLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_statusLabel.numberOfLines = 0;
    qyParm_statusLabel.textColor = kTitleColor222;
    qyParm_statusLabel.font = kGlobelRegularFont(14);
    [qyParm_headerView addSubview:qyParm_statusLabel];
    self.qyParm_statusLabel = qyParm_statusLabel;
    
    
    UIButton *qyParm_resubmitButton = [[UIButton alloc] init];
    qyParm_resubmitButton.backgroundColor = kThemeColor;
    qyParm_resubmitButton.titleLabel.font = kGlobelRegularFont(14);
    [qyParm_resubmitButton setTitle:@"重新提交" forState:UIControlStateNormal];
    [qyParm_resubmitButton setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
    [qyParm_resubmitButton addTarget:self action:@selector(qyFunc_resubmit) forControlEvents:UIControlEventTouchUpInside];
    qyParm_resubmitButton.hidden = YES;
    [self addSubview:qyParm_resubmitButton];
    self.qyParm_resubmitButton = qyParm_resubmitButton;
    
}

- (void)qyFunc_setViewDataWithModel:(QYCLA_UserCertificationModel *)qyParm_certificationModel {
    self.qyParm_certificationModel = qyParm_certificationModel;
    
    
    if (qyParm_certificationModel.certificationType == YZEUserCertificationRefuse) {
        self.qyParm_statusImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("user_certification_refuse")];

        self.qyParm_resubmitButton.hidden = NO;
    } else if (qyParm_certificationModel.certificationType == YZEUserCertificationSuccess) {
        self.qyParm_statusImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("user_certification_success")];

        self.qyParm_resubmitButton.hidden = YES;
    } else if (qyParm_certificationModel.certificationType == YZEUserCertificationReviewing) {
        self.qyParm_statusImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("user_certification_reviewing")];

        self.qyParm_resubmitButton.hidden = YES;
    }
    
    self.qyParm_statusLabel.text = qyParm_certificationModel.remark;
    
    [self.dataSourceArray removeAllObjects];
    
    YZEUserCertificationStatusModel *nameModel = [[YZEUserCertificationStatusModel alloc] init];
    nameModel.title = @"真实姓名";
    nameModel.subTitle = [qyParm_certificationModel.real_name qyFunc_replaceWithAsteriskFromIndex:1];
    

    YZEUserCertificationStatusModel *idModel = [[YZEUserCertificationStatusModel alloc] init];
    idModel.title = @"身份证号";
    idModel.subTitle = [qyParm_certificationModel.id_number qyFunc_replaceWithAsteriskFromIndex:4 toIndex:2];
    

    [self.dataSourceArray addObject:nameModel];
    [self.dataSourceArray addObject:idModel];
    
    [self.tableView reloadData];
    
    [self setNeedsLayout];
    [self layoutIfNeeded];
}

- (void)qyFunc_resubmit {
    
    self.hidden = YES;
}


- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    YZEUserCertificationStatusCell *cell = [YZEUserCertificationStatusCell qyFunc_cellWithTableView:tableView];
    
    YZEUserCertificationStatusModel *model = self.dataSourceArray[indexPath.row];
    
    [cell qyFunc_setCellDataWithModel:model];
    
    return cell;
    
}

- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
    
}


- (void)layoutSubviews {
    
    [super layoutSubviews];
    
    CGFloat resubmitButtonH = kScaleWidth(35);
    CGFloat resubmitButtonX = kScaleWidth(15);
    CGFloat resubmitButtonY = self.height - resubmitButtonH - kScaleWidth(100);
    CGFloat resubmitButtonW = self.width - resubmitButtonX * 2;
    self.qyParm_resubmitButton.frame = CGRectMake(resubmitButtonX, resubmitButtonY, resubmitButtonW, resubmitButtonH);
    [self.qyParm_resubmitButton qyFunc_cornerAllCornersWithCornerRadius:self.qyParm_resubmitButton.height * 0.5];
    
    
    CGFloat tableViewX = 0;
    CGFloat tableViewY = 0;
    CGFloat tableViewW = self.width - tableViewX * 2;
    CGFloat tableViewH = resubmitButtonY - kScaleWidth(15) - tableViewY;
    self.tableView.frame = CGRectMake(tableViewX, tableViewY, tableViewW, tableViewH);
    
    
    CGFloat headerViewX = tableViewX;
    CGFloat headerViewY = 0;
    CGFloat headerViewW = tableViewW;
    CGFloat qyParm_headerViewH = kScaleWidth(310);
    self.qyParm_headerView.frame = CGRectMake(headerViewX, headerViewY, headerViewW, qyParm_headerViewH);
    
    
    CGFloat statusLabelX = kScaleWidth(15);
    CGFloat statusLabelY = kScaleWidth(217);
    CGFloat statusLabelW = tableViewW - statusLabelX * 2;
    CGFloat statusLabelH = [self.qyParm_statusLabel.text qyFunc_sizeWithFont:self.qyParm_statusLabel.font maxW:statusLabelW].height;
    self.qyParm_statusLabel.frame = CGRectMake(statusLabelX, statusLabelY, statusLabelW, statusLabelH);
    
    UIImage *qyParm_statusImage = self.qyParm_statusImageView.image;
    
    
    CGFloat statusImageViewW = qyParm_statusImage.size.width;
    CGFloat statusImageViewH = qyParm_statusImage.size.height;
    CGFloat statusImageViewX = (tableViewW - statusImageViewW) * 0.5;
    CGFloat statusImageViewY = kScaleWidth(34);
    self.qyParm_statusImageView.frame = CGRectMake(statusImageViewX, statusImageViewY, statusImageViewW, statusImageViewH);
    
}


@end
