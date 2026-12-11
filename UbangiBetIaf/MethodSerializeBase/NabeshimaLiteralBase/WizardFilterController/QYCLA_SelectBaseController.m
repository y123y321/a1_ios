
#import "QYCLA_SelectBaseController.h"
#import "QYCLA_SelectBaseCell.h"
@interface QYCLA_SelectBaseController ()
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, strong) NSMutableArray *qyParm_selectArray;
@end
static NSString * const reuseId = @"QYCLA_SelectBaseCell";
@implementation QYCLA_SelectBaseController

- (NSString *)qyFunc_selectType {
    return @"";




}

- (NSString *)qyParm_titleString {
    return @"";




}

- (NSInteger)maxSelectCount {
    return 1;
}

- (NSString *)qyFunc_selectString {
    return @"";




}

- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.view.backgroundColor = kColor(0xffffff);
    
    [self qyFunc_setNavigationBar];
    
    [self qyFunc_setUpView];
    
    [self qyFunc_getData];
}

- (void)qyFunc_setNavigationBar {
    
    UIBarButtonItem *saveItem = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(qyFunc_saveSelect) titleColor:kTitleColor222 titleFont:kGlobelRegularFont(14) title:@"保存"];
    self.gk_navRightBarButtonItem = saveItem;
   
}

- (void)qyFunc_setUpView {
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.text = self.qyParm_titleString;
    titleLabel.textColor = kTitleColor222;
    titleLabel.font = kGlobelRegularFont(13);
    [self.view addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    NSMutableParagraphStyle *paragraphStyle = [[NSMutableParagraphStyle alloc] init];
    paragraphStyle.firstLineHeadIndent = kMargin16;
    titleLabel.attributedText = [NSMutableAttributedString qyFunc_setAttributesWithDictionry:@{NSParagraphStyleAttributeName : paragraphStyle} text:self.qyParm_titleString];

    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.itemSize = CGSizeMake(kScaleWidth(84), kScaleWidth(36));
    layout.minimumLineSpacing = kScaleWidth(15);
    layout.minimumInteritemSpacing = 0;
    
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    [collectionView qyFunc_contentInsetAdjustmentBehavior];
    collectionView.contentInset = UIEdgeInsetsMake(kScaleWidth(10), kScaleWidth(36), kScaleWidth(10), kScaleWidth(36));
    collectionView.dataSource = self;
    collectionView.delegate = self;
    collectionView.backgroundColor = kColor(0xffffff);
    [collectionView registerClass:[QYCLA_SelectBaseCell class] forCellWithReuseIdentifier:reuseId];
    [self.view addSubview:collectionView];
    self.collectionView = collectionView;
    
}

- (void)qyFunc_getData {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"type"] = self.qyFunc_selectType;

    
    [[RequestManager shareInstance] qyFunc_requestWithPath:qyParm_MCOSelectBase pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        
        NSDictionary *data = [responseObject valueForKey:@"d"];




        
        NSString *select = [data valueForKey:kHMD("select")];

        
        NSArray *array = [select componentsSeparatedByString:@","];




        
        NSArray *selectedArray = [self.qyFunc_selectString componentsSeparatedByString:@","];




        
        for (NSString *string in array) {
            
            QYCLA_SelectBaseModel *model = [[QYCLA_SelectBaseModel alloc] init];
            model.title = string;
            
            for (NSString *selectedString in selectedArray) {
                
                if ([selectedString isEqualToString:string]) {
                    model.isSelect = YES;
                    [self.qyParm_selectArray addObject:model];
                }
            }
            
            [self.dataSourceArray addObject:model];
        }
        
        [self.collectionView reloadData];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    
    return self.dataSourceArray.count;
    
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_SelectBaseCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:reuseId forIndexPath:indexPath];
    
    QYCLA_SelectBaseModel *model = self.dataSourceArray[indexPath.row];

    [cell qyFunc_setCellDataWithModel:model];
    
    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    
    if (self.maxSelectCount > 0) {
        
        QYCLA_SelectBaseModel *model = self.dataSourceArray[indexPath.row];
        if (model.isSelect == YES) {
            model.isSelect = NO;
            [self.qyParm_selectArray removeObject:model];
            [self.collectionView reloadData];
            return;
        }
        
        
        model.isSelect = YES;
        
        [self.qyParm_selectArray addObject:model];
        
        
        if (self.qyParm_selectArray.count > self.maxSelectCount) {
            QYCLA_SelectBaseModel *removeModel = [self.qyParm_selectArray firstObject];
            removeModel.isSelect = NO;
            [self.qyParm_selectArray removeObject:removeModel];
        }
        
        [self.collectionView reloadData];
    }
    
}

- (void)qyFunc_saveSelect {
    
    if (self.qyParm_selectArray.count > 0) {
        NSMutableArray *array = [NSMutableArray array];
        for (QYCLA_SelectBaseModel *model in self.qyParm_selectArray) {
            
            [array addObject:model.title];
        }
        
        NSString *temItems = [array componentsJoinedByString:@","];




        
        if ([temItems isEqualToString:self.qyFunc_selectString]) {
            [self.navigationController popViewControllerAnimated:YES];
            return;
        }
        
        NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
        parameters[self.qyFunc_selectType] = temItems;
        
        [QYCLA_CommonRequestManager qyFunc_userEditInfoWithParameters:parameters qySucHandler:^{
            
            if (self.qyParm_selectHandler) {
                self.qyParm_selectHandler();
            }
            [self.navigationController popViewControllerAnimated:YES];
        }];
        
    } else {
        [Toast showTipsViewWithString:self.qyParm_titleString];
    }
}


- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    
    CGFloat titleLabelX = 0;
    CGFloat titleLabelY = 0;
    CGFloat titleLabelW = self.view.width;
    CGFloat titleLabelH = kScaleWidth(43);
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
    CGFloat collectionViewX = 0;
    CGFloat collectionViewY = self.titleLabel.bottom;
    CGFloat collectionViewW = self.view.width;
    CGFloat collectionViewH = self.view.height - collectionViewY;
    self.collectionView.frame = CGRectMake(collectionViewX, collectionViewY, collectionViewW, collectionViewH);
}

- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}

- (NSMutableArray *)qyParm_selectArray {
    
    if (!_qyParm_selectArray) {
        _qyParm_selectArray = [NSMutableArray array];
    }
    return _qyParm_selectArray;
}


@end
