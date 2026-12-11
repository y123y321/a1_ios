
#import "QYCLA_HS_DecorationRoomNumController.h"
#import "QYCLA_NumberBaseModel.h"

@interface QYCLA_HS_DecorationRoomNumController ()

@property(nonatomic, strong)NSMutableArray <QYCLA_NumberBaseModel *>*numArray;

@end

@implementation QYCLA_HS_DecorationRoomNumController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.collectionView.mj_footer.hidden = true;
}

-(NSString *)getEmptyText{
    return [NSString stringWithFormat:@"暂无牌照出售\n有需要请联系官方人员%@", [QYCLA_UserDefaults qyFunc_getConfigModel].service_wechat];
}

-(void)requestData{
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("ornament/specialnumber/partyLicenseList") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {


         NSDictionary *data = [responseObject valueForKey:@"d"];

       NSArray *list = [data valueForKey:@"list"];


        self.numArray = [NSArray yy_modelArrayWithClass:[QYCLA_NumberBaseModel class] json:list.yy_modelToJSONString].mutableCopy;
        if (self.page == 1 && self.numArray.count) {
            self.numArray.firstObject.isSelect = YES;
            self.bottomView.numberModel = self.numArray.firstObject;
        }

        [self.collectionView reloadData];
        if (self.numArray.count > 0) {
            self.collectionView.backgroundView = nil;
        }else{
            self.collectionView.backgroundView = self.emptyView;
        }
        [self.collectionView reloadData];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
        [self.collectionView.mj_header endRefreshing];
        [self.collectionView.mj_footer endRefreshing];
    } showLoading:NO];
}


-(void)buttomViewConfirmButtonAction{
    [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:@"是否确认购买牌照" leftTitle:@"取消" leftAction:^{
        
    } rightRititle:@"购买" rightAction:^{
        NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
        QYCLA_NumberBaseModel *model = [self.numArray objectAtIndex:self.selectIndex];
        
        parameters[kHMD("party_license_id")] = model.party_license_id;


        
        [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("ornament/specialnumber/buyPartyLicense") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {


             NSDictionary *d = [responseObject valueForKey:@"d"];

           NSString *user_coin = [NSString stringWithFormat:@"%@", [d valueForKey:@"user_coin"]];
           
           QYCLA_UserModel *qyParm_userModel = [QYCLA_UserDefaults qyFunc_getUserModel];
           qyParm_userModel.user_coin = user_coin;
           [QYCLA_UserDefaults qyFunc_storeUserModel:qyParm_userModel];
            [QYCLA_YZEGlobalTool qyFunc_showTitle:@"购买成功" content:[NSString stringWithFormat:@"%@",[d valueForKey:@"text"]] leftTitle:@"关闭" rightRititle:@"我知道了" rightAction:^{
            }];
        } qyFiaHandler:^(NSError * _Nonnull error) {
        }];
    }];
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.numArray.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    QYCLA_HS_DecorationMallCell *cell;
    cell = [collectionView dequeueReusableCellWithReuseIdentifier:kDecorationMallCellIdentifier forIndexPath:indexPath];
    cell.cate = self.cate;
    cell.numberModel = self.numArray[indexPath.row];

    return cell;
}

-(void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{
    
    if (self.selectIndex == indexPath.row) {
        return;
    }
    
    QYCLA_NumberBaseModel *model = [self.numArray objectAtIndex:self.selectIndex];
    model.isSelect = NO;
    [self.numArray replaceObjectAtIndex:self.selectIndex withObject:model];
    
    QYCLA_NumberBaseModel *currentModel = self.numArray[indexPath.row];
    currentModel.isSelect = YES;
    [self.numArray replaceObjectAtIndex:indexPath.row withObject:currentModel];
    
    
    NSIndexPath *deIndexPath = [NSIndexPath indexPathForRow:self.selectIndex inSection:0];
    [self.collectionView reloadItemsAtIndexPaths:@[deIndexPath, indexPath]];
    self.selectIndex = indexPath.row;
    
    self.bottomView.numberModel = currentModel;
}


@end
