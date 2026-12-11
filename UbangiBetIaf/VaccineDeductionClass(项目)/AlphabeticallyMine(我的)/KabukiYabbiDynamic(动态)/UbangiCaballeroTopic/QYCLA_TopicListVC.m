
#import "QYCLA_TopicListVC.h"
#import "QYCLA_TopicCell.h"
#import "QYCLA_TagViewModel.h"
#import "QYCLA_XZZoneTagMainVC.h"
#import "WHC_AutoLayout.h"

@interface QYCLA_TopicListVC ()<UICollectionViewDelegate,UICollectionViewDataSource>

@property (nonatomic, strong) UICollectionView *qyParm_groupCollection;

@end

@implementation QYCLA_TopicListVC

- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.view.backgroundColor = kWhiteColor;
    [self initDataSource];
}

- (void)setupUI {
    
    self.gk_navTitle = @"全部话题";


    
    [self.view addSubview:self.qyParm_groupCollection];
    self.qyParm_groupCollection.whc_TopSpace(0).whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpace(0);

    self.tableView.hidden = true;
//
//    [self.tableView registerClass:[QYCLA_TopicCell class] forCellReuseIdentifier:kHMD("XZTopicCell")];
//
//
//    self.tableView.rowHeight = kScaleWidth(88);
}

- (void)initDataSource {
    
    MJWeakSelf;
    [QYCLA_TagViewModel GetDynamicSuccessHandler:^(NSArray * _Nonnull arrData) {
        [weakSelf.dataSource removeAllObjects];
        [weakSelf.dataSource addObjectsFromArray:arrData];
        [weakSelf.qyParm_groupCollection reloadData];
    }];
    
//    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
//        [weakSelf.tableView.mj_header endRefreshing];
//    });
    
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_TopicCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("XZTopicCell")];

    cell.model = self.dataSource[indexPath.row];
    return cell;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    
    return self.dataSource.count;
}


- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    
    XZTagModel *model = self.dataSource[indexPath.row];
    
    QYCLA_XZZoneTagMainVC *vc = [[QYCLA_XZZoneTagMainVC alloc] init];
    vc.qyParm_tag_id = model.short_posts_tag_id;
    [self.navigationController pushViewController:vc animated:true];
    
}


- (UICollectionView *)qyParm_groupCollection{
    if (!_qyParm_groupCollection) {
        UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc]init];
        layout.minimumLineSpacing = 0;
        layout.minimumInteritemSpacing = 0;
        layout.sectionInset = UIEdgeInsetsMake(0, 0, 0, 0);
        
        float width = kWidth/2;
        
        layout.itemSize = CGSizeMake(width, kScaleWidth(160));
        UICollectionView *collection = [[UICollectionView alloc]initWithFrame:CGRectMake(0, 0, kWidth, 100) collectionViewLayout:layout];
        collection.showsHorizontalScrollIndicator = NO;
//        collection.backgroundColor = [UIColor whiteColor];
        [collection registerClass:[QYCLA_TopicCell2 class] forCellWithReuseIdentifier:@"QYCLA_TopicCell2"];
        

        collection.delegate = self;
        collection.dataSource = self;
        _qyParm_groupCollection = collection;
    }
    return _qyParm_groupCollection;
}


- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.dataSource.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_TopicCell2 *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"QYCLA_TopicCell2" forIndexPath:indexPath];

    
    cell.model = self.dataSource[indexPath.row];

    
    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    XZTagModel *model = self.dataSource[indexPath.row];
    
    QYCLA_XZZoneTagMainVC *vc = [[QYCLA_XZZoneTagMainVC alloc] init];
    vc.qyParm_tag_id = model.short_posts_tag_id;
    [self.navigationController pushViewController:vc animated:true];
}


@end
