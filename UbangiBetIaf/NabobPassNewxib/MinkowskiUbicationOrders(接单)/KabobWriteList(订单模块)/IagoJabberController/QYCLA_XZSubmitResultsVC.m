
#import "QYCLA_XZSubmitResultsVC.h"
#import "QYCLA_PublicLabel.h"
#import "QYCLA_OrderModel.h"
#import "QYCLA_XZSelectView.h"
#import "LEEAlert.h"

@interface QYCLA_XZSubmitResultsVC ()

@property (weak, nonatomic) IBOutlet UIImageView *qyParm_iconImgView;
@property (weak, nonatomic) IBOutlet QYCLA_PublicLabel *name;
@property (weak, nonatomic) IBOutlet QYCLA_PublicLabel *userId;
@property (strong, nonatomic) IBOutletCollection(QYCLA_PublicLabel) NSArray<UILabel *> *qyParm_rigthLabels;
@property (weak, nonatomic) IBOutlet UILabel *qyParm_amountLabel;
@property (weak, nonatomic) IBOutlet UIImageView *qyParm_sexImg;

@property (weak, nonatomic) IBOutlet UIImageView *qyParm_rigthImg;
@property (weak, nonatomic) IBOutlet QYCLA_PublicLabel *qyParm_rigthLabel;

@end

@implementation QYCLA_XZSubmitResultsVC

- (void)viewDidLoad {
    [super viewDidLoad];
    
    [self initData];
}

- (void)initData {
    
    NSString *finsh = !_qyParm_orderModel.finish_count.isNotBlank ? _qyParm_orderModel.order_count : _qyParm_orderModel.finish_count;
    
    self.gk_navTitle = @"提交结果";
    kCornerViewBorderRadius(_qyParm_iconImgView, _qyParm_iconImgView.width/2, 0, [UIColor clearColor]);
    [_qyParm_iconImgView sd_setImageWithURL:[NSURL URLWithString:[QYCLA_UserDefaults qyFunc_getUserModel].user_avatar] placeholderImage:kUserImage];
    _name.text = [QYCLA_UserDefaults qyFunc_getUserModel].user_nickname;
    _userId.text= kstrForMat(kHMD("ID: "), [QYCLA_UserDefaults qyFunc_getUserModel].user_number);


    _qyParm_amountLabel.text = @(finsh.intValue * self.qyParm_orderModel.order_single_coin.intValue).stringValue;
    _qyParm_rigthImg.image = [QYCLA_Image qyFunc_imageNamed:kHMD("mine_setting_arrow")];

    
    NSString *defaultStr1 = [NSString stringWithFormat:@"%@ (%@)",_qyParm_orderModel.order_count,_qyParm_orderModel.skill_single_unit];
    NSString *okCount = finsh;
    
    int qyParm_num = _qyParm_orderModel.order_count.intValue - finsh.intValue;
    NSString *defaultStr2 = [NSString stringWithFormat:@"%d (%@)",qyParm_num,_qyParm_orderModel.skill_single_unit];
    
    NSArray *datas = @[_qyParm_orderModel.skill_name,defaultStr1,okCount,defaultStr2];
    [_qyParm_rigthLabels enumerateObjectsUsingBlock:^(UILabel *obj, NSUInteger idx, BOOL * _Nonnull stop) {
        obj.text = datas[idx];
    }];
    
     NSMutableAttributedString *attributedString = [[NSMutableAttributedString alloc] initWithString:self.name.text];
    NSTextAttachment *attchment = [[NSTextAttachment alloc]init];
    attchment.bounds = CGRectMake(5, 0, kSEXICONWIDTH, kSEXICONHEIGHT);
    attchment.image = [QYCLA_Image qyFunc_imageNamed:[[QYCLA_UserDefaults qyFunc_getUserModel].user_gender qyFunc_returnSexImageNamedWithUserGender]];
    NSAttributedString *string = [NSAttributedString attributedStringWithAttachment:(NSTextAttachment *)(attchment)];
    [attributedString appendAttributedString:string];   


    self.name.attributedText = attributedString;
    
    _qyParm_rigthLabel.attributedText = [NSString qyFunc_returnTechnicianPriceAttr:_qyParm_orderModel.order_single_coin :_qyParm_orderModel.skill_single_unit];
}

- (IBAction)qyParm_sumbitAction:(id)sender {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("technician/order/accounting") pamameters:@{kHMD("order_id") : _qyParm_orderModel.order_id ,kHMD("finish_count") : _qyParm_rigthLabels[2].text} qySucHandler:^(id  _Nonnull responseObject) {


        
        if (_qyParm_RefeshBack) {
            _qyParm_RefeshBack();
        }
        [self.navigationController popViewControllerAnimated:YES];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
        
    } qyParm_endRefresh:^{
        
        
    } showLoading:YES];
}

- (IBAction)begain:(id)sender {
    
    kWeakObj(self);
    QYCLA_XZSelectView *view = [[QYCLA_XZSelectView alloc] initWithCount:self.qyParm_orderModel.order_count.intValue];
    view.size = CGSizeMake(kWidth, kScaleWidth(192));
    [view qyFunc_cornerByRoundingCorners:UIRectCornerTopLeft | UIRectCornerTopRight cornerRadius:8];
    view.qyParm_NumCallBack = ^(NSString * _Nonnull qyParm_num) {
        kStrongObj(self);
        self.qyParm_rigthLabels[2].text = qyParm_num;
        self.qyParm_amountLabel.text = @(qyParm_num.intValue * self.qyParm_orderModel.order_single_coin.intValue).stringValue;
        int count = self.qyParm_orderModel.order_count.intValue - qyParm_num.intValue;
        NSString *defaultStr2 = [NSString stringWithFormat:@"%d (%@)",count,self.qyParm_orderModel.skill_single_unit];
        self.qyParm_rigthLabels.lastObject.text = defaultStr2;
    };
    
    LEEAlert.actionsheet.config.
     LeeHeaderColor([UIColor clearColor]).
     LeeHeaderInsets(UIEdgeInsetsMake(0, 0, 0, 0)).
     LeeActionSheetBottomMargin(0).
     LeeActionSheetBackgroundColor([UIColor whiteColor]).
     LeeCustomView(view).
     LeeMaxWidth(kWidth).
     LeeShow();
    
}


@end
