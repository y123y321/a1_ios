
#import "QYCLA_XZUserRefundVC.h"
#import "QYCLA_PublicLabel.h"
#import "QYCLA_OrderModel.h"
#import "UITextView+XZTextView.h"
#import "QYCLA_SkillModel.h"
#import "QYCLA_XZListSeletedView.h"
#import "LEEAlert.h"
#import "QYCLA_XZOrderDetailVC.h"
#import "QYCLA_XZSliderView.h"

@interface QYCLA_XZUserRefundVC ()
@property (weak, nonatomic) IBOutlet UIView *contentView;
@property (weak, nonatomic) IBOutlet NSLayoutConstraint *top;

@property (weak, nonatomic) IBOutlet UIImageView *qyParm_iconImgView;
@property (weak, nonatomic) IBOutlet QYCLA_PublicLabel *name;
@property (weak, nonatomic) IBOutlet QYCLA_PublicLabel *userId;
@property (weak, nonatomic) IBOutlet QYCLA_PublicLabel *qyParm_amountLabel;
@property (weak, nonatomic) IBOutlet UIImageView *qyParm_sexImg;
@property (strong, nonatomic) IBOutletCollection(UIImageView) NSArray *qyParm_rigthImgs;
@property (weak, nonatomic) IBOutlet UITextView *textView;
@property (weak, nonatomic) IBOutlet QYCLA_PublicLabel *qyParm_tkType;
@property (weak, nonatomic) IBOutlet QYCLA_PublicLabel *qyParm_tkMoeny;
@property (weak, nonatomic) IBOutlet QYCLA_PublicLabel *qyParm_reson;


@property (nonatomic, strong) QYCLA_XZListSeletedView *qyParm_selectView;
@property (nonatomic, strong) QYCLA_XZSliderView *qyParm_sliderView;
@property (nonatomic, strong) NSMutableArray *qyParm_titleArr;
@property (nonatomic, strong) NSArray *qyParm_cofigArr;
@property (nonatomic, assign) NSInteger qyParm_cilkIndex;

@property (nonatomic, assign) NSString *qyParm_coinNum;

@end

@implementation QYCLA_XZUserRefundVC

- (void)viewDidLoad {
    [super viewDidLoad];
    
    [self initData];
    
    [self setupUI];
}

- (void)setupUI {
    
    self.gk_navTitle = @"退款";
    
    kCornerViewBorderRadius(_qyParm_iconImgView, _qyParm_iconImgView.width/2, 0, [UIColor clearColor]);
    [_qyParm_iconImgView sd_setImageWithURL:[NSURL URLWithString:_qyParm_orderModel.user_avatar] placeholderImage:kUserImage];
    _name.text = _qyParm_orderModel.user_nickname;
    _name.adjustsFontSizeToFitWidth = YES;
    
        NSMutableAttributedString *attributedString = [[NSMutableAttributedString alloc] initWithString:self.name.text];
       NSTextAttachment *attchment = [[NSTextAttachment alloc]init];
       attchment.bounds = CGRectMake(5, 0, kSEXICONWIDTH, kSEXICONHEIGHT);
       attchment.image = [QYCLA_Image qyFunc_imageNamed:[[QYCLA_UserDefaults qyFunc_getUserModel].user_gender qyFunc_returnSexImageNamedWithUserGender]];
       NSAttributedString *string = [NSAttributedString attributedStringWithAttachment:(NSTextAttachment *)(attchment)];
       [attributedString appendAttributedString:string];   


       self.name.attributedText = attributedString;
    
    _userId.text = kstrForMat(@"ID：", _qyParm_orderModel.user_number);


    _qyParm_amountLabel.attributedText = [NSString qyFunc_returnTechnicianPriceAttr:_qyParm_orderModel.order_single_coin :_qyParm_orderModel.skill_single_unit];
    _qyParm_sexImg.image = [QYCLA_Image qyFunc_imageNamed:[[QYCLA_UserDefaults qyFunc_getUserModel].user_gender qyFunc_returnSexImageNamedWithUserGender]];
    [_qyParm_rigthImgs enumerateObjectsUsingBlock:^(UIImageView *obj, NSUInteger idx, BOOL * _Nonnull stop) {
        obj.image = [QYCLA_Image qyFunc_imageNamed:kHMD("mine_setting_arrow")];

    }];
    self.textView.placeholder = @"请输入退款说明";
    self.textView.qyParm_limitLength = @50;
    self.qyParm_tkType.text = @"全额退款";
    self.qyParm_tkMoeny.text = kstrForMat(_qyParm_orderModel.order_coin, kCoinNameTechnician);
    _qyParm_coinNum = _qyParm_orderModel.order_single_coin;
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(keyboardWillChangeFrame:) name:UIKeyboardWillShowNotification object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(keyboardDidHide:) name:UIKeyboardWillHideNotification object:nil];
}

- (IBAction)qyParm_cilkAction:(UIButton *)sender {
    
    self.qyParm_cilkIndex = sender.tag;
    if (sender.tag == 0 || sender.tag == 2) {
        if (sender.tag == 2) {
            self.qyParm_selectView.datas = self.qyParm_titleArr;
        } else {
            self.qyParm_selectView.datas = self.qyParm_cofigArr;
        }
        LEEAlert.actionsheet.config.
         LeeHeaderColor([UIColor clearColor]).
         LeeActionSheetBackgroundColor([UIColor whiteColor]).
         LeeHeaderInsets(UIEdgeInsetsMake(0, 0, 0, 0)).
         LeeActionSheetBottomMargin(0).
         LeeCustomView(self.qyParm_selectView).
         LeeMaxWidth(kWidth).
         LeeShow();
    } else {
        if ([_qyParm_tkType.text isEqualToString:@"全额退款"]) {
            return;
        }
        self.qyParm_sliderView.maxStr = _qyParm_orderModel.order_coin;
        LEEAlert.actionsheet.config.
         LeeActionSheetBackgroundColor([UIColor whiteColor]).
         LeeHeaderColor([UIColor clearColor]).
         LeeHeaderInsets(UIEdgeInsetsMake(0, 0, 0, 0)).
         LeeActionSheetBottomMargin(0).
         LeeCustomView(self.qyParm_sliderView).
         LeeMaxWidth(kWidth).
         LeeShow();
    }
    
}

- (void)initData {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("technician/order/configReason") pamameters:@{@"category" : kHMD("refund")} qySucHandler:^(id  _Nonnull responseObject) {



        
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

- (IBAction)sumbit:(UIButton *)sender {
    
    if ([_qyParm_reson.text isEqualToString:@"请选择"]) {
        [Toast showTipsViewWithString:@"请选择退款原因"];
        return;
    }
    
    if (!_textView.text.isNotBlank) {
        [Toast showTipsViewWithString:@"请输入退款说明"];
        return;
    }
    
    NSDictionary *qyParm_dict = @{
        @"order_id" : _qyParm_orderModel.order_id,
        @"refund_coin" : self.qyParm_coinNum,
        @"refund_result" : _qyParm_reson.text,
        @"refund_remark" : _textView.text
    };
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("technician/order/refund") pamameters:qyParm_dict qySucHandler:^(id  _Nonnull responseObject) {

        
        
        QYCLA_XZOrderDetailVC *vc = [[QYCLA_XZOrderDetailVC alloc] init];
        vc.qyParm_orderModel = self.qyParm_orderModel;
        [self.navigationController pushViewController:vc animated:YES];
        
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } qyParm_endRefresh:^{
        
    } showLoading:YES];
    
    
}


- (QYCLA_XZListSeletedView *)qyParm_selectView {
    if (!_qyParm_selectView) {
        _qyParm_selectView = [[QYCLA_XZListSeletedView alloc] initWithTitle:@"退款类型" isShowVoicTitle:NO];
        _qyParm_selectView.size = CGSizeMake(kWidth, kScaleWidth(250));
        [_qyParm_selectView qyFunc_cornerByRoundingCorners:(UIRectCornerTopLeft | UIRectCornerTopRight) cornerRadius:kScaleWidth(10)];
        kWeakObj(self);
        _qyParm_selectView.qyParm_SeletedCallBack = ^(NSString * _Nonnull seletedRson) {
            kStrongObj(self);
            if (self.qyParm_cilkIndex == 0) {
                self.qyParm_tkType.text = seletedRson;
                if ([seletedRson isEqualToString:@"部分退款"]) {
                    self.qyParm_tkMoeny.text = kstrForMat(@"0", kCoinNameTechnician);
                }
            } else {
                self.qyParm_reson.text = seletedRson;
            }
            if ([seletedRson isEqualToString:@"全额退款"]) {
                self.qyParm_tkMoeny.text = kstrForMat(self.qyParm_orderModel.order_coin, kCoinNameTechnician);
            }
            [LEEAlert closeWithCompletionBlock:nil];
        };
    }
    return _qyParm_selectView;
}

- (QYCLA_XZSliderView *)qyParm_sliderView {
    if (!_qyParm_sliderView) {
        _qyParm_sliderView = [[QYCLA_XZSliderView alloc] init];
        [_qyParm_sliderView qyFunc_cornerByRoundingCorners:(UIRectCornerTopLeft | UIRectCornerTopRight) cornerRadius:7];
        kWeakObj(self);
        _qyParm_sliderView.qyParm_tkMoenyCallBack = ^(NSString * _Nonnull sureNum) {
            kStrongObj(self);
            self.qyParm_coinNum = sureNum;
            [LEEAlert closeWithCompletionBlock:nil];
            self.qyParm_tkMoeny.text = kstrForMat(sureNum,kCoinNameTechnician);
        };
    }
    return _qyParm_sliderView;
}


- (NSMutableArray *)qyParm_titleArr {
    if (!_qyParm_titleArr) {
        _qyParm_titleArr = [@[] mutableCopy];
    }
    return _qyParm_titleArr;
}

- (NSArray *)qyParm_cofigArr {
    
    QYCLA_SkillModel *model1 = [[QYCLA_SkillModel alloc] init];
    model1.title = @"全额退款";
    
    QYCLA_SkillModel *model2 = [[QYCLA_SkillModel alloc] init];
    model2.title = @"部分退款";
    
    return @[model1,model2];
}


- (void)keyboardWillChangeFrame:(NSNotification *)notification{
    CGFloat duration = [notification.userInfo[UIKeyboardAnimationDurationUserInfoKey] floatValue];
    
    CGRect keyboardFrame = [notification.userInfo[UIKeyboardFrameEndUserInfoKey] CGRectValue];
    
    CGFloat transformY = keyboardFrame.origin.y - self.view.frame.size.height;
    
    [UIView animateWithDuration:duration animations:^{
        self.top.constant = transformY + kNoStatusNavigationBarHeight;
    }];
}
- (void)keyboardDidHide:(NSNotification *)notification{
    CGFloat duration = [notification.userInfo[UIKeyboardAnimationDurationUserInfoKey] floatValue];
    [UIView animateWithDuration:duration animations:^{
        self.top.constant = 0;
    }];
}

- (void)dealloc {
    [[NSNotificationCenter defaultCenter]removeObserver:self];
}

@end
