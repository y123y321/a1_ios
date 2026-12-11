
#import "QYCLA_XZZoneCategoryTopicVC.h"
#import "QYCLA_TagViewModel.h"
#import "QYCLA_XZHeaderTopCell.h"
#import "QYCLA_XZZoneTagMainVC.h"

@interface QYCLA_XZZoneCategoryTopicVC ()<UICollectionViewDataSource,UICollectionViewDelegate>

@property (strong, nonatomic) UICollectionView *collectionView;

@property (nonatomic, strong) NSMutableArray<XZTagModel *> *qyParm_tagsData;

@end

@implementation QYCLA_XZZoneCategoryTopicVC

- (void)viewDidLoad {
    [super viewDidLoad];
    
    UIView *qyParm_contenView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, kWidth, kScaleWidth(88))];
    qyParm_contenView.backgroundColor = [UIColor whiteColor];
    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.itemSize = CGSizeMake(kScaleWidth(128), kScaleWidth(64));
    layout.minimumLineSpacing = 10;
    layout.minimumInteritemSpacing = 10;
    layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame: CGRectMake(16, 0, kWidth - 32, kScaleWidth(80)) collectionViewLayout:layout];
    collectionView.dataSource = self;
    collectionView.delegate = self;
    collectionView.showsHorizontalScrollIndicator = false;
    collectionView.backgroundColor = [UIColor clearColor];
    [collectionView registerClass:[QYCLA_XZHeaderTopCell class] forCellWithReuseIdentifier:kHMD("FIVEFIVECLAS_XZHeaderTopCell")];


    [qyParm_contenView addSubview:collectionView];
    self.collectionView = collectionView;
    
    UIView *qyParm_lineView = [[UIView alloc] initWithFrame:CGRectMake(0, collectionView.bottom, kWidth, 8)];
    qyParm_lineView.backgroundColor = kColor(0xf4f5fa);
    [qyParm_contenView addSubview:qyParm_lineView];
    
    self.tableView.tableHeaderView = qyParm_contenView;
    
    [self initData];
}


- (__kindof UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_XZHeaderTopCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("FIVEFIVECLAS_XZHeaderTopCell") forIndexPath:indexPath];


    cell.model = self.qyParm_tagsData[indexPath.row];
    return cell;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.qyParm_tagsData.count;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    
    [QYCLA_MGJRouter openURL:kHMD("PUSH-1") withUserInfo:@{kHMD("tag_id") : self.qyParm_tagsData[indexPath.row].short_posts_tag_id} completion:nil];

}

- (void)initData {
    
    MJWeakSelf;
    [QYCLA_TagViewModel GetDynamicSuccessHandler:^(NSArray * _Nonnull arrData) {
        [weakSelf.qyParm_tagsData addObjectsFromArray:arrData];
        
        if (arrData.count == 0){
            CGRect frame = self.tableView.tableHeaderView.frame;
            frame.size.height = 0;
            self.tableView.tableHeaderView.frame = frame;
            self.tableView.tableHeaderView.clipsToBounds = true;
        }else{
            
        }
        [weakSelf.collectionView reloadData];
    }];
    
}


- (NSMutableArray *)qyParm_tagsData {
    if (!_qyParm_tagsData) {
        _qyParm_tagsData = @[].mutableCopy;
    }
    return _qyParm_tagsData;
}

@end
