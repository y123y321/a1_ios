
#import "QYCLA_XZRefundVC.h"
#import "QYCLA_SkillModel.h"
#import "QYCLA_XZListSeletedView.h"
#import "QYCLA_PublicLabel.h"
#import "LEEAlert.h"
#import "UITextView+XZTextView.h"

@interface QYCLA_XZRefundVC ()<UITextViewDelegate>

@property (nonatomic, strong) NSMutableArray *qyParm_titleArr;

@property (nonatomic, strong) QYCLA_XZListSeletedView *qyParm_selectView;
@property (weak, nonatomic) IBOutlet QYCLA_PublicLabel *qyParm_resonLabel;
@property (weak, nonatomic) IBOutlet UITextView *qyParm_remarkTextView;
@property (weak, nonatomic) IBOutlet UIImageView *qyParm_rigthjtImg;

@end

@implementation QYCLA_XZRefundVC

- (void)viewDidLoad {
    [super viewDidLoad];

    self.gk_navTitle = @"拒绝退款";
    self.qyParm_remarkTextView.placeholder = @"选填";
    self.qyParm_remarkTextView.qyParm_limitLength = @50;
        
    _qyParm_rigthjtImg.image = [QYCLA_Image qyFunc_imageNamed:kHMD("mine_setting_arrow")];

    
    [self initData];
}

- (void)initData {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("technician/order/configReason") pamameters:@{@"category" : kHMD("refuse_refund")} qySucHandler:^(id  _Nonnull responseObject) {



        
        NSDictionary *data = [responseObject valueForKey:@"d"];




        NSString *jsonStr = data[kHMD("reason")];

        for (NSString *title in [jsonStr componentsSeparatedByString:@","]) {




            QYCLA_SkillModel *model = [[QYCLA_SkillModel alloc] init];
            model.title = title;
            [self.qyParm_titleArr addObject:model];
        }
        self.qyParm_selectView.datas = self.qyParm_titleArr;
       } qyFiaHandler:^(NSError * _Nonnull error) {
           
           
       } qyParm_endRefresh:^{
           
       } showLoading:NO];
}

- (NSMutableArray *)qyParm_titleArr {
    if (!_qyParm_titleArr) {
        _qyParm_titleArr = [@[] mutableCopy];
    }
    return _qyParm_titleArr;
}

- (QYCLA_XZListSeletedView *)qyParm_selectView {
    if (!_qyParm_selectView) {
        _qyParm_selectView = [[QYCLA_XZListSeletedView alloc] initWithTitle:@"拒绝原因" isShowVoicTitle:NO];
        _qyParm_selectView.size = CGSizeMake(kWidth, kScaleWidth(250));
        [_qyParm_selectView qyFunc_cornerByRoundingCorners:(UIRectCornerTopLeft | UIRectCornerTopRight) cornerRadius:kScaleWidth(10)];
        kWeakObj(self);
        _qyParm_selectView.qyParm_SeletedCallBack = ^(NSString * _Nonnull seletedRson) {
            kStrongObj(self);
            self.qyParm_resonLabel.text = seletedRson;
            [LEEAlert closeWithCompletionBlock:nil];
        };
    }
    return _qyParm_selectView;
}


- (IBAction)openSeleteView:(id)sender {
    LEEAlert.actionsheet.config.
     LeeHeaderColor([UIColor clearColor]).
     LeeActionSheetBackgroundColor([UIColor whiteColor]).
     LeeHeaderInsets(UIEdgeInsetsMake(0, 0, 0, 0)).
     LeeActionSheetBottomMargin(0).
     LeeCustomView(self.qyParm_selectView).
     LeeMaxWidth(kWidth).
     LeeShow();
}


- (IBAction)sumBit:(UIButton *)sender {
    
    if ([_qyParm_resonLabel.text isEqualToString:@"请选择"]) {
        [Toast showTipsViewWithString:@"请选择拒绝原因"];
        return;
    }
    
    NSDictionary *qyParm_dict = @{
        @"order_id" : _order_id,
        @"refuse_reason" : _qyParm_resonLabel.text,
        @"refuse_remark" : _qyParm_remarkTextView.text
    };
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("technician/order/refuseRefund") pamameters:qyParm_dict qySucHandler:^(id  _Nonnull responseObject) {

        
        if (_qyParm_RefeshBack) {
            _qyParm_RefeshBack();
        }
        [self.navigationController popViewControllerAnimated:YES];
        
     
        } qyFiaHandler:^(NSError * _Nonnull error) {
            
        } qyParm_endRefresh:^{
            
        } showLoading:YES];
    
}

@end
