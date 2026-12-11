


#import "QYCLA_ReportTypeView.h"

@interface YZEReportTypeModel : NSObject

@property (nonatomic, assign) BOOL isSelect;
@property (nonatomic, copy) NSString *title;

@end

@implementation YZEReportTypeModel

+ (instancetype)qyFunc_modelWithTitle:(NSString *)title {
    
    YZEReportTypeModel *model = [[YZEReportTypeModel alloc] init];
    model.title = title;
    model.isSelect = NO;
    return model;
    
}


@end

@interface YZEReportTypeCell : UICollectionViewCell
@property (nonatomic, weak) UIImageView *qyParm_selectImageView;
@property (nonatomic, weak) UILabel *titleLabel;
@end

@implementation YZEReportTypeCell

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        self.backgroundColor = kColor(0xffffff);
        [self qyFunc_setUpCell];
    }
    return self;
}

- (void)qyFunc_setUpCell {
    
    UIImageView *qyParm_selectImageView = [[UIImageView alloc] init];
    [self.contentView addSubview:qyParm_selectImageView];
    self.qyParm_selectImageView = qyParm_selectImageView;
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.font = kGlobelRegularFont(14);
    titleLabel.textColor = kTitleColor222;
    [self.contentView addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
}

- (void)qyFunc_setDataWithModel:(YZEReportTypeModel *)model {
  
    if (model.isSelect == YES) {
        self.qyParm_selectImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("set_room_select_yes")];

    } else {
        self.qyParm_selectImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("set_room_select_no")];

    }
    self.titleLabel.text = model.title;
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat selectImageViewW = kScaleWidth(15);
    CGFloat selectImageViewH = kScaleWidth(15);
    CGFloat selectImageViewX = kMargin15;
    CGFloat selectImageViewY = (self.height - selectImageViewH) * 0.5;
    self.qyParm_selectImageView.frame = CGRectMake(selectImageViewX, selectImageViewY, selectImageViewW, selectImageViewH);
    
    
    CGFloat titleLabelX = self.qyParm_selectImageView.right + kScaleWidth(10);
    CGFloat titleLabelY = 0;
    CGFloat titleLabelW = self.width - titleLabelX;
    CGFloat titleLabelH = self.height;
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
}


@end

@interface QYCLA_ReportTypeView ()<UICollectionViewDataSource, UICollectionViewDelegate>
@property (nonatomic, weak) id <YZEReportTypeViewDelegate> delegate;
@property (nonatomic, weak) UICollectionView *collectionView;
@property (nonatomic, strong) NSIndexPath *qyParm_selectIndexPath;

@property(nonatomic, assign) BOOL qyParm_isFenghao;
@end
static NSString * const reuseId = @"YZEReportTypeCell";
@implementation QYCLA_ReportTypeView

+ (instancetype)qyFunc_reportTypeViewWithDelegate:(id <YZEReportTypeViewDelegate>)delegate qyParm_isFenghao:(BOOL)qyParm_isFenghao{

    return [[self alloc] initWithDelegate:delegate qyParm_isFenghao:qyParm_isFenghao];
}


- (instancetype)initWithDelegate:(id<YZEReportTypeViewDelegate>)delegate qyParm_isFenghao:(BOOL)qyParm_isFenghao{
    
    if (self = [super init]) {
        
        self.delegate = delegate;
        self.qyParm_isFenghao = qyParm_isFenghao;
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    CGFloat widt = kWidth - kMargin16*2;
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.itemSize = CGSizeMake(self.qyParm_isFenghao?widt:widt / COLUMN_COUNT, ITEM_HEIGHT);
    layout.minimumLineSpacing = LINE_SPACING;
    layout.minimumInteritemSpacing = 0;
    
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    collectionView.dataSource = self;
    collectionView.delegate = self;
    collectionView.backgroundColor = [UIColor clearColor];
    [collectionView registerClass:[YZEReportTypeCell class] forCellWithReuseIdentifier:reuseId];
    [self addSubview:collectionView];
    self.collectionView = collectionView;
    
    [self collectionView:collectionView didSelectItemAtIndexPath:[NSIndexPath indexPathForItem:0 inSection:0]];
    
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.qyParm_reportArray.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    YZEReportTypeModel *model = self.qyParm_reportArray[indexPath.row];
    
    YZEReportTypeCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:reuseId forIndexPath:indexPath];
    
    [cell qyFunc_setDataWithModel:model];
    
    return cell;
    
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    
    if (!self.qyParm_isFenghao) {
        YZEReportTypeModel *originModel = self.qyParm_reportArray[indexPath.row];
        originModel.isSelect = !originModel.isSelect;
        [collectionView reloadData];
    }else{
        if (self.qyParm_selectIndexPath != nil) {
            YZEReportTypeModel *originModel = self.qyParm_reportArray[self.qyParm_selectIndexPath.row];
            originModel.isSelect = NO;
        }
        YZEReportTypeModel *newModel = self.qyParm_reportArray[indexPath.row];
        newModel.isSelect = YES;
        [collectionView reloadData];
        self.qyParm_selectIndexPath = indexPath;
    }
    
    
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_reportTypeViewDidSelectReportType:)]) {
        if (self.qyParm_isFenghao) {
            QYCLA_ConfigModel *model = [QYCLA_UserDefaults qyFunc_getConfigModel];
            [self.delegate qyFunc_reportTypeViewDidSelectReportType:model.forbid_duration[indexPath.row]];
        }else{
            NSMutableArray *arr = [NSMutableArray new];
            for (YZEReportTypeModel *model in self.qyParm_reportArray) {
                if (model.isSelect) {
                    [arr addObject:model.title];
                }
            }
            if (arr.count > 0) {
                [self.delegate qyFunc_reportTypeViewDidSelectReportType:[arr componentsJoinedByString:@","]];

            }
        }
    }
}


- (NSArray *)qyParm_reportArray {
    
    if (!_qyParm_reportArray) {
        if (self.qyParm_isFenghao) {
            QYCLA_ConfigModel *model = [QYCLA_UserDefaults qyFunc_getConfigModel];
            if (model.forbid_duration.count > 0) {
                NSMutableArray *arr = [NSMutableArray array];
                for (NSString *str in model.forbid_duration) {
                    if ([str  isEqualToString: @"-1"]) {



                        YZEReportTypeModel *model1 = [YZEReportTypeModel qyFunc_modelWithTitle:@"永久"];
                        [arr addObject:model1];
                    }else{
                        YZEReportTypeModel *model1 = [YZEReportTypeModel qyFunc_modelWithTitle:kstrForMat(str, @"天")];
                        [arr addObject:model1];
                    }
                }
                self.qyParm_lineCount = arr.count;
                _qyParm_reportArray = arr;
            }
        }else{
            YZEReportTypeModel *model1 = [YZEReportTypeModel qyFunc_modelWithTitle:@"诈骗"];
            YZEReportTypeModel *model2 = [YZEReportTypeModel qyFunc_modelWithTitle:@"政治"];
            YZEReportTypeModel *model3 = [YZEReportTypeModel qyFunc_modelWithTitle:@"侵权举报"];
            YZEReportTypeModel *model4 = [YZEReportTypeModel qyFunc_modelWithTitle:@"侮辱诋毁"];
            YZEReportTypeModel *model5 = [YZEReportTypeModel qyFunc_modelWithTitle:@"色情"];
            YZEReportTypeModel *model6 = [YZEReportTypeModel qyFunc_modelWithTitle:@"广告"];
            _qyParm_reportArray = @[model1, model2, model3, model4, model5, model6];
            self.qyParm_lineCount = 2;
        }
    }
    return _qyParm_reportArray;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.collectionView.frame = self.bounds;
}

@end
