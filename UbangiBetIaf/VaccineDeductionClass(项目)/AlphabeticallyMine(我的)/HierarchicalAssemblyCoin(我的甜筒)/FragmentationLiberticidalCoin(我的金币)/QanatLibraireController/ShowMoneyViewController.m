//
//  ShowMoneyViewController.m
//  QYPUCT
//
//  Created by panda on 16/7/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import "ShowMoneyViewController.h"
#import "AccountModel.h"
#import "QYCLA_UserCertificationModel.h"
#import "CountdownClass.h"
#import "RecodeViewController.h"
#import "WithdrawCollectionViewCell.h"
#import "LEEAlert.h"
#import "WithdrawModel.h"

@interface ShowMoneyViewController ()<UICollectionViewDelegateFlowLayout,UICollectionViewDataSource,UICollectionViewDelegate>
@property (weak, nonatomic) IBOutlet UITextField *moneyTextField;
@property (weak, nonatomic) IBOutlet UILabel *accountLab;
@property (weak, nonatomic) IBOutlet UIButton *aliPayBtn;
@property (weak, nonatomic) IBOutlet UIButton *bankBtn;


@property (weak, nonatomic) IBOutlet UITextField *accountTextField;
@property (weak, nonatomic) IBOutlet UITextField *nameTextField;
@property (weak, nonatomic) IBOutlet UITextField *phoneTextField;
@property (weak, nonatomic) IBOutlet UITextField *codeTextField;

@property (weak, nonatomic) IBOutlet NSLayoutConstraint *phoneLayoutHieght;
@property (weak, nonatomic) IBOutlet NSLayoutConstraint *messageLayoutHeight;
@property (weak, nonatomic) IBOutlet UIButton *fixAccountBtn;

@property (weak, nonatomic) IBOutlet UILabel *showMoneyLab;

@property (nonatomic ,copy) NSString *userRealName;

@property (weak, nonatomic) IBOutlet UIButton *codeBtn;

@property (weak, nonatomic) IBOutlet UICollectionView *collectionView;
@property (weak, nonatomic) IBOutlet NSLayoutConstraint *collectionViewHeightLayout;

@property (nonatomic, strong) NSArray * withdrawArray;

@property (nonatomic, assign) BOOL isSendMsg;
@end

@implementation ShowMoneyViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view from its nib.
    self.gk_navTitle = @"提现";
    self.withdrawArray = [NSArray array];
    
    self.collectionView.delegate= self;
    self.collectionView.dataSource = self;
    [self.collectionView registerNib:[UINib nibWithNibName:@"WithdrawCollectionViewCell" bundle:nil] forCellWithReuseIdentifier:@"WithdrawCollectionViewCell"];
    
    self.gk_navRightBarButtonItem = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(recodeList) title:@"记录"];
    
    self.showMoneyLab.text = [NSString stringWithFormat:@"可提现金额%@元",self.earning];
    [self initDataForAlipay];
    //默认是支付宝
    [self requestData:@"zfb"];
    [self qyFunc_getData];
}

-(void)recodeList{
    RecodeViewController * vc = [[RecodeViewController alloc] initWithNibName:@"RecodeViewController" bundle:nil];
    [self.navigationController pushViewController:vc animated:YES];
}
-(void)requestData:(NSString *)type{
    
    NSMutableDictionary *dic = [NSMutableDictionary dictionary];
    dic[@"account_category"] = type;

    kWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:@"user/withdraw/account" pamameters:dic qySucHandler:^(id  _Nonnull responseObject) {
        NSDictionary *dic = [NSDictionary dictionaryWithDictionary:responseObject[@"d"]];
        AccountModel * model = [AccountModel yy_modelWithJSON:dic];
        if (model.account.isNotBlank){
            
            //已经有账户了
            if ([type isEqualToString:@"bank"]){
                
                NSString * jsonString = model.account;
                NSData *jsonData = [jsonString dataUsingEncoding:NSUTF8StringEncoding];
                NSError *error;
                NSDictionary *dict = [NSJSONSerialization JSONObjectWithData:jsonData options:NSJSONReadingMutableContainers error:&error];
                weakSelf.accountTextField.text = [NSString stringWithFormat:@"%@",dict[@"cardNo"]];
            }else{
                weakSelf.accountTextField.text = model.account;
            }
            weakSelf.nameTextField.text = model.real_name;
            weakSelf.phoneTextField.text= model.account_phone;
            
            weakSelf.accountTextField.userInteractionEnabled = false;
            weakSelf.nameTextField.userInteractionEnabled = false;
            weakSelf.phoneTextField.userInteractionEnabled = false;
            weakSelf.messageLayoutHeight.constant = 0;
            weakSelf.fixAccountBtn.hidden = false;
            
            weakSelf.isSendMsg = false;
        }else{
            //没有填写账户
            
            weakSelf.accountTextField.userInteractionEnabled = true;
            weakSelf.nameTextField.userInteractionEnabled = true;
            weakSelf.phoneTextField.userInteractionEnabled = true;
            weakSelf.messageLayoutHeight.constant = 68;
            weakSelf.fixAccountBtn.hidden = true;
            weakSelf.isSendMsg = true;
        }
        
        //都有提现的类型
        if (model.withdrawTypes.count >0) {
            weakSelf.withdrawArray = [NSArray arrayWithArray:model.withdrawTypes];
            weakSelf.collectionViewHeightLayout.constant = 60 * weakSelf.withdrawArray.count + 40;
            [weakSelf.collectionView reloadData];
        }else{
            weakSelf.collectionViewHeightLayout.constant = 0;
        }
    

    } qyFiaHandler:^(NSError * _Nonnull error) {
            
    }];
}

- (void)qyFunc_getData {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"user_id"] = [QYCLA_UserDefaults qyFunc_getUserModel].user_id;
    
    kWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/profile/certification") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        NSDictionary *data = [responseObject valueForKey:@"d"];
        QYCLA_UserCertificationModel *qyParm_certificationModel = [QYCLA_UserCertificationModel qyFunc_modelWithJson:data];
        
        weakSelf.userRealName = qyParm_certificationModel.real_name;
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
}

-(void)initDataForAlipay{
    self.aliPayBtn.selected = YES;
    self.bankBtn.selected = NO;
    self.aliPayBtn.layer.borderColor = kColor(0x5D40F5).CGColor;
    self.bankBtn.layer.borderColor = kColor(0xF4F5FA).CGColor;
    self.accountTextField.placeholder = @"请填写本人的支付宝账号";
    self.nameTextField.placeholder = @"请填写本人的支付宝真实姓名";
    self.phoneLayoutHieght.constant = 0;
    self.messageLayoutHeight.constant = 0;
}

-(void)initDataForBank{
    self.aliPayBtn.selected = NO;
    self.bankBtn.selected = YES;
    self.aliPayBtn.layer.borderColor = kColor(0xF4F5FA).CGColor;
    self.bankBtn.layer.borderColor = kColor(0x5D40F5).CGColor;
    self.accountTextField.placeholder = @"请填写本人的银行卡卡号";
    self.nameTextField.placeholder = @"请填写本人的银行卡真实姓名";
    self.phoneLayoutHieght.constant = 68;
    self.messageLayoutHeight.constant = 0;

}

//全部提现
- (IBAction)showMoneyClick:(id)sender {
    self.moneyTextField.text = self.earning;
}

//修改提现账号
- (IBAction)showAccountClick:(id)sender {
    self.accountTextField.userInteractionEnabled = true;
    self.nameTextField.userInteractionEnabled = true;
    self.phoneTextField.userInteractionEnabled = true;
    self.isSendMsg = true;
    self.messageLayoutHeight.constant = 68;
}
//支付宝
- (IBAction)alipayClick:(id)sender {
    [self initDataForAlipay];
    [self requestData:@"zfb"];
}

//银行卡
- (IBAction)bankClick:(id)sender {
    [self initDataForBank];
    [self requestData:@"bank"];

}

//获取验证码
- (IBAction)messageClick:(id)sender {
    
    NSString *phoneText = @"";
    if (self.aliPayBtn.selected){
        phoneText = self.accountTextField.text;
    }else{
        phoneText = self.phoneTextField.text;
    }
    
    if (![NSString validatePhone:phoneText]){
        [Toast showTipsViewWithString:@"请输入正确的手机号"];
        return;
    }
    
    NSMutableDictionary *dic = [NSMutableDictionary dictionary];
    dic[@"withdraw_phone"] = phoneText;
    [[RequestManager shareInstance] qyFunc_requestWithPath:@"account/verifycode/withdraw" pamameters:dic qySucHandler:^(id  _Nonnull responseObject) {
        
        NSString *code = [NSString stringWithFormat:@"%@",responseObject[@"c"]];
        NSString *msg = [NSString stringWithFormat:@"%@",responseObject[@"m"]];
        if ([code isEqualToString:@"0"]){
            [Toast showTipsViewWithString:@"发送成功"];
            [self countdown];
        }else{
            [Toast showTipsViewWithString:msg];
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
}
-(void)countdown{
    [CountdownClass CountdownTime:60 countdownMove:^(double time) {
        [self performSelectorOnMainThread:@selector(countdownTimeMove:) withObject:[NSNumber numberWithDouble:time] waitUntilDone:YES];
    } countdownEnd:^(double time) {
        [self performSelectorOnMainThread:@selector(countdownTimeEnd:) withObject:[NSNumber numberWithDouble:time] waitUntilDone:YES];
    }];
}
-(void)countdownTimeMove:(NSNumber*)time{
    [self.codeBtn setTitle:[NSString stringWithFormat:@"%.0fs",[time doubleValue]] forState:UIControlStateNormal];
    self.codeBtn.userInteractionEnabled = NO;
}
-(void)countdownTimeEnd:(NSNumber*)time{
    [self.codeBtn setTitle:@"重新发送" forState:UIControlStateNormal];
    self.codeBtn.userInteractionEnabled = YES;
}

//立即提现
- (IBAction)moneyClick:(id)sender {
        
    if (!self.moneyTextField.text.isNotBlank){
        [Toast showTipsViewWithString:@"请输入提现金额"];
        return;
    }
    
    //判断是支付宝还是银行卡
    if (self.aliPayBtn.selected == YES){
        if (!self.accountTextField.text.isNotBlank){
            [Toast showTipsViewWithString:@"请输入支付宝账户"];
            return;
        }
        if (!self.nameTextField.text.isNotBlank){
            [Toast showTipsViewWithString:@"请输入真实姓名"];
            return;
        }

    }else{
        if (!self.accountTextField.text.isNotBlank){
            [Toast showTipsViewWithString:@"请输入银行卡卡号"];
            return;
        }
        if (!self.nameTextField.text.isNotBlank){
            [Toast showTipsViewWithString:@"请输入银行卡真实姓名"];
            return;
        }
        if (!self.phoneTextField.text.isNotBlank){
            [Toast showTipsViewWithString:@"请输入银行卡绑定手机号码"];
            return;
        }

    }
    
    if (![self.nameTextField.text isEqualToString:_userRealName]){
        [Toast showTipsViewWithString:@"提现姓名与真人认证的姓名不一样，如有疑问，联系客服"];
        return;
    }
    if (self.isSendMsg){
        if (!self.codeTextField.text.isNotBlank){
            [Toast showTipsViewWithString:@"请输入手机号验证码"];
            return;
        }
    }
    
    if (self.withdrawArray.count >0) {
        WithdrawTypesModel *seleteModel = nil;
        //选择一个提现的类型
        for (WithdrawTypesModel *model in self.withdrawArray) {
            if (model.isSelete) {
                seleteModel = model;
                break;
            }
        }
        
        if (!seleteModel) {
            [Toast showTipsViewWithString:@"请选择提现类型"];
            return;
        }
    }
   
    
    //先调用手续费的接口
    NSMutableDictionary *dic = [NSMutableDictionary dictionary];
    dic[@"cash"] = self.moneyTextField.text;
    dic[@"category"] = @"dot";
        
    if (self.withdrawArray.count >0) {
        WithdrawTypesModel *seleteModel = nil;
        //选择一个提现的类型
        for (WithdrawTypesModel *model in self.withdrawArray) {
            if (model.isSelete) {
                seleteModel = model;
                break;
            }
        }
        dic[@"withdraw_id"] = seleteModel.withdraw_id;
    }else{
        dic[@"withdraw_id"] = @"0";
    }
    if (self.aliPayBtn.selected == YES) {
        dic[@"account_category"] = @"zfb";
    }else{
        dic[@"account_category"] = @"bank";
    }
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:@"user/withdraw/calculateServiceCharge" pamameters:dic qySucHandler:^(id  _Nonnull responseObject) {
        WithdrawModel * model = [WithdrawModel yy_modelWithDictionary:responseObject[@"d"]];
        //单月提现额度
        if (model.month_limit_notice.isNotBlank) {
            [self showMonthAlert:model];
        }else{
            if ([model.service_charge isEqualToString:@"0"]){
                [self requestDataForShowMoney];
            }else{
                [self showAlert:model];
            }
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
}


-(void)requestDataForShowMoney{
    
    
    NSMutableDictionary *dic = [NSMutableDictionary dictionary];
    if (self.aliPayBtn.selected){
        dic[@"account"] = self.accountTextField.text;
        dic[@"account_category"] = @"zfb";

    }else{
        dic[@"card_no"] = self.accountTextField.text;
        dic[@"account_category"] = @"bank";

    }
    dic[@"name"] = self.nameTextField.text;
    if (self.bankBtn.selected){
        dic[@"account_phone"] = self.phoneTextField.text;
        dic[@"account_category"] = @"bank";
    }else{
        dic[@"account_category"] = @"zfb";
    }
    dic[@"cash"] = self.moneyTextField.text;
    
    if (self.isSendMsg){
        dic[@"code"] = self.codeTextField.text;
    }
    dic[@"category"] = @"dot";
    
    
    if (self.withdrawArray.count >0) {
        WithdrawTypesModel *seleteModel = nil;
        //选择一个提现的类型
        for (WithdrawTypesModel *model in self.withdrawArray) {
            if (model.isSelete) {
                seleteModel = model;
                break;
            }
        }
        dic[@"withdraw_id"] = seleteModel.withdraw_id;
    }else{
        dic[@"withdraw_id"] = @"0";
    }

    
    [[RequestManager shareInstance] qyFunc_requestWithPath:@"user/withdraw/add" pamameters:dic qySucHandler:^(id  _Nonnull responseObject) {
        NSString *code = [NSString stringWithFormat:@"%@",responseObject[@"c"]];
        NSString *msg = [NSString stringWithFormat:@"%@",responseObject[@"m"]];

        if ([code isEqualToString:@"0"]){
            [Toast showTipsViewWithString:@"提交成功"];
            [self.navigationController popToRootViewControllerAnimated:YES];
        }else{
            [Toast showTipsViewWithString:msg];
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
}
     
     
-(void)showAlert:(WithdrawModel *)model{
        
    NSString *des = [NSString stringWithFormat:@"本次提现手续费￥%@",model.service_charge];
        
    LEEAlert.alert.config.LeeAddTitle(^(UILabel * _Nonnull label) {
        label.text = @"确认提现";
        label.font = kGlobelMediumFont(16);
        label.textColor = kTitleColor222;
    })
    .LeeAddContent(^(UILabel * _Nonnull label) {
        label.text = des;
        label.font = kGlobelRegularFont(12);
        label.textColor = kTitleColor666;
    })
    .LeeAddAction(^(LEEAction * _Nonnull action) {
        action.insets = UIEdgeInsetsMake(20, 20, 20, 10);
        action.height = 40;
        action.cornerRadius = 20;
        action.borderColor = kLineColor;
        action.title = @"取消";
        action.font = kGlobelMediumFont(14);
        action.titleColor = kTitleColor666;
        action.backgroundColor = kLineColor;
        action.clickBlock = ^{
            [Toast showTipsViewWithString:@"提现取消"];

        };
    })
    .LeeAddAction(^(LEEAction * _Nonnull action) {
        action.insets = UIEdgeInsetsMake(20, 10, 20, 20);
        action.height = 40;
        action.cornerRadius = 20;
        action.borderColor = kThemeColor;
        action.title = @"确认";
//        action.backgroundColor = kThemeColor;
        action.backgroundImage = [UIImage  backGradualImageBySize:CGSizeMake(120, 40)];
        action.titleColor = kWhiteColor;
        action.font = kGlobelMediumFont(14);
        action.clickBlock = ^{
            [self requestDataForShowMoney];
        };
    })
    .LeeQueue(true)
    .LeePriority(100)
    .LeeShow();
}
-(void)showMonthAlert:(WithdrawModel *)model{
        
    NSString *des = [NSString stringWithFormat:@"本次提现手续费￥%@",model.service_charge];
        
    UIView *showView = [[UIView alloc] initWithFrame:CGRectMake(kScaleWidth(16), kScaleWidth(6), kScaleWidth(280), kScaleWidth(100))];
    
    YYLabel *lable = [[YYLabel alloc] initWithFrame:CGRectMake(kScaleWidth(12), kScaleWidth(2), kScaleWidth(280)-2*kScaleWidth(12), kScaleWidth(100))];
    lable.numberOfLines = 0;
    lable.preferredMaxLayoutWidth = kScaleWidth(260);
    lable.textAlignment = NSTextAlignmentCenter;
    
    NSMutableAttributedString *title = [[NSMutableAttributedString alloc] initWithString:model.month_limit_notice];
    title.yy_font = kGlobelRegularFont(14);
    title.yy_color = kTitleColor666;

    NSMutableAttributedString *desMoney = [[NSMutableAttributedString alloc] initWithString:des];;
    desMoney.yy_font = kGlobelRegularFont(12);
    desMoney.yy_color = kTitleColor999;

    [title yy_appendString:@"\n"];
    [title yy_appendString:@"\n"];
    [title appendAttributedString:desMoney];
    lable.attributedText = title;
    
    [showView addSubview:lable];

    
    LEEAlert.alert.config.LeeAddTitle(^(UILabel * _Nonnull label) {
        label.text = @"确认提现";
        label.font = kGlobelMediumFont(16);
        label.textColor = kTitleColor222;
    })
    .LeeAddCustomView(^(LEECustomView *custom) {
        custom.view = showView;
        custom.positionType = LEECustomViewPositionTypeCenter;
    })
    .LeeAddAction(^(LEEAction * _Nonnull action) {
        action.insets = UIEdgeInsetsMake(20, 20, 20, 10);
        action.height = 40;
        action.cornerRadius = 20;
        action.borderColor = kLineColor;
        action.title = @"取消";
        action.font = kGlobelMediumFont(14);
        action.titleColor = kTitleColor666;
        action.backgroundColor = kLineColor;
        action.clickBlock = ^{
            [Toast showTipsViewWithString:@"提现取消"];

        };
    })
    .LeeAddAction(^(LEEAction * _Nonnull action) {
        action.insets = UIEdgeInsetsMake(20, 10, 20, 20);
        action.height = 40;
        action.cornerRadius = 20;
        action.borderColor = kThemeColor;
        action.title = @"确认";
//        action.backgroundColor = kThemeColor;
        action.backgroundImage = [UIImage  backGradualImageBySize:CGSizeMake(120, 40)];
        action.titleColor = kWhiteColor;
        action.font = kGlobelMediumFont(14);
        action.clickBlock = ^{
            [self requestDataForShowMoney];
        };
    })
    .LeeQueue(true)
    .LeePriority(100)
    .LeeShow();
}

#pragma mark UICollectionView


- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section{
    return self.withdrawArray.count;
}
- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath{
    CGFloat width = kWidth - 17*2 - 16;
    return CGSizeMake(width, 60);
}
- (__kindof UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath{
    WithdrawCollectionViewCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"WithdrawCollectionViewCell" forIndexPath:indexPath];
    cell.model = [self.withdrawArray ls_objectAtIndex:indexPath.row];
    cell.seleteTypeClick = ^{
        [self collectionView:collectionView didSelectItemAtIndexPath:indexPath];
    };
    return cell;
}
- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{
    
    WithdrawTypesModel *currentModel = [self.withdrawArray ls_objectAtIndex:indexPath.row];
    for (WithdrawTypesModel *model in self.withdrawArray) {
        if ([currentModel.withdraw_id isEqualToString:model.withdraw_id]) {
            model.isSelete = true;
        }else{
            model.isSelete = false;
        }
    }
    [self.collectionView reloadData];
}
@end

