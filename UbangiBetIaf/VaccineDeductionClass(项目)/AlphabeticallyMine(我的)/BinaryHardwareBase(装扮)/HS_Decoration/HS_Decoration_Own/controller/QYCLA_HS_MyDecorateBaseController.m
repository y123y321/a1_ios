
#import "QYCLA_HS_MyDecorateBaseController.h"

@interface QYCLA_HS_MyDecorateBaseController ()



@end

@implementation QYCLA_HS_MyDecorateBaseController


-(void)viewWillAppear:(BOOL)animated{
    [super viewWillAppear:animated];
    if (self.needReloadDataWhenAppear && self.currentDecorationId.integerValue != 0) {
        [self requestData];
        self.currentDecorationId = @"";

        self.needReloadDataWhenAppear = NO;
    }
    
}

- (void)viewDidLoad {
    [super viewDidLoad];
    [self configUI];
    [self requestData];
}

-(void)configUI{
    
}

-(void)requestData{
    
}


-(NSString *)getCategoryStr{
    NSString *str;
    switch (self.cate) {
        case HSDecorationCateAvatar:
            str = kHMD("avatar_frame");
            break;
        case HSDecorationCateLightWave:
            str = kHMD("sound_wave");
            break;
        case HSDecorationCateEntrance:
            str = kHMD("entrance_effects");
            break;
        case HSDecorationCateRide:
            str = kHMD("mount");
            break;
        case HSDecorationCateBubble:
            str = kHMD("bubble");
            break;
        case HSDecorationCateMainPage:
            str = kHMD("profile_effects");
            break;
        case HSDecorationCateTitle:
            str = kHMD("title");
            break;
        case HSDecorationCateHold:
            str = kHMD("host_seat");

            break;
        default:
            break;
    }
    
    return str;
}

-(void)effectDecoration:(QYCLA_MyDecorationDetailModel *)model{
    NSMutableDictionary *parametes = [NSMutableDictionary dictionary];
    parametes[[NSString stringWithFormat:@"user_%@",[self getCategoryStr]]] = model.ornament_id;
    if (self.cate == HSDecorationCateTitle) {
        parametes = @{[NSString stringWithFormat:@"user_%@_id",[self getCategoryStr]]: model.ornament_id}.mutableCopy;
    }
    
    [QYCLA_CommonRequestManager qyFunc_userEditInfoWithParameters:parametes qySucHandler:^{
        [self requestData];
        
        NSString *cateStr;
        switch (self.cate) {
            case HSDecorationCateBubble:
                cateStr = @"炫彩气泡更换成功！";
                break;
            case HSDecorationCateMainPage:
                cateStr = @"主页特效更换成功！";
                break;
            case HSDecorationCateHold:
                cateStr = @"主持头饰更换成功！";
                break;
            case HSDecorationCateRide:
                cateStr = @"座驾更换成功！";
                break;
            case HSDecorationCateTitle:
                cateStr = @"头衔更换成功！";
                break;
            case HSDecorationCateAvatar:
                cateStr = @"个性头饰更换成功！";
                break;
            case HSDecorationCateEntrance:
                cateStr = @"入场特效更换成功！";
                break;
            case HSDecorationCateLightWave:
                cateStr = @"发言光波更换成功！";
                break;
            default:
                break;
        }
        [Toast showTipsViewWithString:cateStr];
        
    }];
}

-(UIView *)listView{
    return self.view;
}

-(NSMutableArray <QYCLA_MyDecorationDetailModel *>*)dataArray{
    if (!_dataArray) {
        _dataArray = [NSMutableArray array];
    }
    return _dataArray;
}

-(QYCLA_HS_MyDecorateListEmptyView *)emptyView{
    if (!_emptyView) {
        _emptyView = [[QYCLA_HS_MyDecorateListEmptyView alloc] initWithFrame:CGRectMake(0.0, 0.0, kWidth, kHeight - kScaleWidth(30.0) - kNavigationBarHeight)];
    }
    return _emptyView;
}

@end
