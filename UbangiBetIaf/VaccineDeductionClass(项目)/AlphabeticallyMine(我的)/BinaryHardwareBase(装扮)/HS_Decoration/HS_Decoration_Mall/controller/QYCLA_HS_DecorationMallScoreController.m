
#import "QYCLA_HS_DecorationMallScoreController.h"
#import "QYCLA_IntegralDecorationBaseModel.h"
#import "QYCLA_IntegralDecorationSectionModel.h"

@interface QYCLA_HS_DecorationMallScoreController ()

@end

@implementation QYCLA_HS_DecorationMallScoreController

- (void)viewDidLoad {
    [super viewDidLoad];
}

-(void)requestData{
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("ornament/ornament/scoreShop") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {

        
        [self.dataArray removeAllObjects];
        
        QYCLA_IntegralDecorationBaseModel *model = [QYCLA_IntegralDecorationBaseModel qyFunc_modelWithJson:[responseObject valueForKey:@"d"]];




        
        [self.dataArray addObjectsFromArray:model.avatar_frame];
        [self.dataArray addObjectsFromArray:model.bubble];
        [self.dataArray addObjectsFromArray:model.mount];
        
        if (self.dataArray.count) {
            self.dataArray.firstObject.isSelect = YES;
            self.bottomView.model = self.dataArray.firstObject;
        }

        [self.collectionView reloadData];
        if (self.dataArray.count > 0) {
            self.collectionView.backgroundView = nil;
        }else{
            self.collectionView.backgroundView = self.emptyView;
        }
        
        
    }otherCodeHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
        [self.collectionView.mj_header endRefreshing];
    } showLoading:NO];
}

@end
