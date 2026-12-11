
#import "QYCLA_HS_MyDecorateCollectController.h"

@interface QYCLA_HS_MyDecorateCollectController ()<UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout>

@property(nonatomic, strong)UICollectionView *collectionView;

@end

@implementation QYCLA_HS_MyDecorateCollectController

- (void)viewDidLoad {
    [super viewDidLoad];
}

-(void)configUI{
    [super configUI];
    
    [self.view addSubview:self.collectionView];
    [self.collectionView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.view);
    }];
}

- (void)requestData {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"category"] = [self getCategoryStr];

    parameters[@"page"] = @"1";

    parameters[kHMD("pagesize")] = @"100";

    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("ornament/ornament/ownerList") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        
        NSDictionary *data = [responseObject valueForKey:@"d"];

        if ([data containsObjectForKey:[NSString stringWithFormat:@"user_%@",[self getCategoryStr]]]) {
            NSDictionary *dic = [data objectForKey:[NSString stringWithFormat:@"user_%@",[self getCategoryStr]]];
            if ([dic containsObjectForKey:kHMD("ornament_id")]) {

                self.currentDecorationId = [dic objectForKey:kHMD("ornament_id")];

            }
        }
        
        NSArray *list = [data valueForKey:@"list"];


        
        self.dataArray = [[NSArray yy_modelArrayWithClass:[QYCLA_MyDecorationDetailModel class] json:list.yy_modelToJSONString] mutableCopy];
        if (self.dataArray.count == 0) {
            self.collectionView.backgroundView = self.emptyView;
        }else{
            self.collectionView.backgroundView = nil;
        }
        [self.collectionView reloadData];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
        [self.collectionView.mj_footer endRefreshing];
        [self.collectionView.mj_header endRefreshing];
    } showLoading:NO];
}



-(NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section{
    return self.dataArray.count;
}

-(__kindof UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath{
    QYCLA_HS_MyDecorateColelctCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kMyDecorateCollectCell forIndexPath:indexPath];
    cell.currentDecorationId = self.currentDecorationId;
    cell.model = self.dataArray[indexPath.row];
    MJWeakSelf
    [cell setEffectiveConfirm:^{
        [weakSelf effectDecoration:weakSelf.dataArray[indexPath.row]];
    }];
    return cell;
}

-(UICollectionView *)collectionView{
    if (!_collectionView) {
        UICollectionViewFlowLayout *layout = [UICollectionViewFlowLayout new];
        layout.itemSize = CGSizeMake(kMyDecorateCollectCellWidth, kScaleWidth(220.0));
        layout.minimumInteritemSpacing = kScaleWidth(5.0);
        layout.minimumLineSpacing = kScaleWidth(16.0);
        layout.sectionInset = UIEdgeInsetsMake(kScaleWidth(20.0), kScaleWidth(12.0), kScaleWidth(20.0), kScaleWidth(12.0));
        _collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
        _collectionView.delegate = self;
        _collectionView.dataSource = self;
        _collectionView.backgroundColor = kBackgroundColor;
        [_collectionView registerClass:[QYCLA_HS_MyDecorateColelctCell class] forCellWithReuseIdentifier:kMyDecorateCollectCell];
        return _collectionView;
    }
    return _collectionView;
}



@end
