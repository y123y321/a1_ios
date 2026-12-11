
#import "QYCLA_HS_DecorationPersonalNumController.h"
#import "QYCLA_NumberBaseModel.h"

@interface QYCLA_HS_DecorationPersonalNumController ()

@property(nonatomic, strong)NSMutableArray <QYCLA_NumberBaseModel *>*numArray;

@end

@implementation QYCLA_HS_DecorationPersonalNumController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.collectionView.mj_footer.hidden = true;
    
}

-(void)requestData{
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"category"] = kHMD("user");



    parameters[@"page"] = @(1);


    parameters[kHMD("pagesize")] = @(99999);



    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("ornament/specialnumber/index") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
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
    [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:@"是否确认购买靓号" leftTitle:@"取消" leftAction:^{
        
    } rightRititle:@"购买" rightAction:^{
        NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
        QYCLA_NumberBaseModel *model = [self.numArray objectAtIndex:self.selectIndex];
        
        parameters[kHMD("number_id")] = model.special_number_id;

        
        [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("ornament/specialnumber/buyUserNumber") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

            
             NSDictionary *d = [responseObject valueForKey:@"d"];




                   
           NSString *user_coin = [NSString stringWithFormat:@"%@", [d valueForKey:@"user_coin"]];
           
           QYCLA_UserModel *qyParm_userModel = [QYCLA_UserDefaults qyFunc_getUserModel];
           qyParm_userModel.user_coin = user_coin;
           [QYCLA_UserDefaults qyFunc_storeUserModel:qyParm_userModel];
            
            [Toast showTipsViewWithString:@"靓号购买成功!"];
            
            
        } qyFiaHandler:^(NSError * _Nonnull error) {
            
        }];
    }];
}

-(NSString *)getEmptyText{
    return [NSString stringWithFormat:@"暂无靓号出售\n有需要请联系官方人员%@", [QYCLA_UserDefaults qyFunc_getConfigModel].service_wechat];
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.numArray.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    QYCLA_HS_DecorationMallCell *cell;
    cell = [collectionView dequeueReusableCellWithReuseIdentifier:kDecorationMallCellIdentifier forIndexPath:indexPath];
    cell.numberModel = self.numArray[indexPath.row];
    cell.cate = self.cate;
    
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
