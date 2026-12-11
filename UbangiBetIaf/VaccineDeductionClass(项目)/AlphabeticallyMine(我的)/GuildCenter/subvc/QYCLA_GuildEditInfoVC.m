
#import "QYCLA_GuildEditInfoVC.h"
#import "WHC_AutoLayout.h"
#import "UITextView+XZTextView.h"
#import "QYCLA_GuildBaseModel.h"

@interface QYCLA_GuildEditInfoVC ()

@property(nonatomic, weak) UILabel *nameLab;
@property(nonatomic, weak) UITextView *xuanyLab;

@property(nonatomic, weak) UIImageView *addImg;
@property(nonatomic, weak) UIButton *deletBtn;


@end

@implementation QYCLA_GuildEditInfoVC

- (void)viewDidLoad {
    [super viewDidLoad];

    self.gk_navTitle = @"修改资料";
    self.view.backgroundColor = kBackgroundColor;
    [self setupView];
    
    self.nameLab.text = self.infoModel.organization_name;
    self.xuanyLab.dataText = self.infoModel.organization_manifesto;
    if (self.infoModel.organization_cover.isNotBlank) {
        [self.addImg qyFunc_setImageWithUrl:self.infoModel.organization_cover];
        self.deletBtn.hidden = false;
    }else{
        self.deletBtn.hidden = true;
    }
}

- (void)touchDelete:(UIButton *)sender {
    self.deletBtn.hidden = true;

    [self.addImg setImage:kIMAGEMake(kHMD("img_add_new"))];

}

- (void)setUrlWithBtn:(NSString *)url {
    self.deletBtn.hidden = false;
    self.infoModel.organization_cover = url;
    [self.addImg qyFunc_setImageWithUrl:url];
}

- (void)saveClick {
    if (!self.infoModel.organization_cover.isNotBlank) {
        [Toast showTipsViewWithString:@"公会封面不能为空"];
        return;
    }
    if (!self.xuanyLab.text.isNotBlank) {
        [self.xuanyLab becomeFirstResponder];
        return;;
    }
    NSDictionary *par = @{kHMD("cover"):self.infoModel.organization_cover,kHMD("manifesto"):self.xuanyLab.text};

    [QYCLA_CommonRequestManager qyFunc_organizationUpdateInfo:par qySucHandler:^(id  _Nonnull responseObject) {
        [self.navigationController popViewControllerAnimated:true];
        [Toast showTipsViewWithString:@"信息提交成功，等待审核"];
    }];
}

- (void)touchAddImg {
    MJWeakSelf
    [QYCLA_YZEGlobalTool qyFunc_showPhotoAlertWithCameraHandler:^{
        [weakSelf qyFunc_takePhotoWithSuccessHandler:^(NSString * _Nonnull url, CGFloat imageWidth, CGFloat imageHeight) {
            [weakSelf setUrlWithBtn:url];
        }];
    } albumHandler:^{
        [weakSelf qyFunc_showImagePickerControllerWithSuccessHandler:^(NSString * _Nonnull url, CGFloat imageWidth, CGFloat imageHeight) {
            [weakSelf setUrlWithBtn:url];
        }];
    }];
}


- (void)setupView {
    UIView *view1 = [UIView new];
    [self.view addSubview:view1];
    view1.backgroundColor = kWhiteColor;
    view1.layer.cornerRadius = kScaleWidth(12);
    view1.whc_Size(kScaleWidth(343), kScaleWidth(52)).whc_CenterX(0).whc_TopSpace(kScaleWidth(8));
    
    UILabel *lab1 = [UILabel newLabByColor:kTitleColor222 font:kGlobelRegularFont(14)];
    lab1.text = @"公会名称";
    [view1 addSubview:lab1];
    lab1.whc_CenterY(0).whc_LeftSpace(kMargin16);
    
    UILabel *lab2 = [UILabel newLabByColor:kTitleColor666 font:kGlobelRegularFont(14)];
    [view1 addSubview:lab2];
    lab2.whc_CenterY(0).whc_LeftSpace(kScaleWidth(105));
    self.nameLab = lab2;
    
    
    UIView *view12 = [UIView new];
    [self.view addSubview:view12];
    view12.backgroundColor = kWhiteColor;
    view12.layer.cornerRadius = kScaleWidth(12);
    view12.whc_Size(kScaleWidth(343), kScaleWidth(168)).whc_CenterX(0).whc_TopSpace(kScaleWidth(68));

    UILabel *lab22 = [UILabel newLabByColor:kTitleColor222 font:kGlobelRegularFont(14)];
    lab22.text = @"公会封面";
    [view12 addSubview:lab22];
    lab22.whc_LeftSpace(kMargin16).whc_TopSpace(kMargin16);

    UIImageView *addImg = [UIImageView qyFunc_markImageByName:kHMD("img_add_new")];

    addImg.userInteractionEnabled = true;
    [addImg addGestureRecognizer:[[UITapGestureRecognizer alloc]initWithTarget:self action:@selector(touchAddImg)]];
    [view12 addSubview:addImg];
    addImg.layer.cornerRadius = 6;
    addImg.layer.masksToBounds = true;
    
    self.addImg = addImg;
    addImg.whc_SizeWH(kScaleWidth(100)).whc_LeftSpace(kMargin16).whc_TopSpace(kScaleWidth(52));
    
    UIButton *deleBnt = [UIButton new];
    [deleBnt setBackgroundImage:kIMAGEMake(kHMD("photo_delete")) forState:UIControlStateNormal];

    self.deletBtn = deleBnt;
    [view12 addSubview:deleBnt];
    deleBnt.whc_RightSpaceEqualViewOffset(addImg, 5).whc_TopSpaceEqualViewOffset(addImg, 5);
    deleBnt.hidden = true;
    [deleBnt addTarget:self action:@selector(touchDelete:) forControlEvents:UIControlEventTouchUpInside];
    
    UIView *view13 = [UIView new];
    [self.view addSubview:view13];
    view13.backgroundColor = kWhiteColor;
    view13.layer.cornerRadius = kScaleWidth(12);
    view13.whc_Size(kScaleWidth(343), kScaleWidth(144)).whc_CenterX(0).whc_TopSpace(kScaleWidth(244));
    UILabel *lab3 = [UILabel newLabByColor:kTitleColor222 font:kGlobelRegularFont(14)];
    lab3.text = @"对外宣言";
    [view13 addSubview:lab3];
    lab3.whc_LeftSpace(kMargin16).whc_TopSpace(kMargin16);

    UITextView *textView = [UITextView new];
    [textView setTextColor:kTitleColor666];
    [textView setFont:kGlobelRegularFont(14)];
    textView.placeholder = @"请输入对外宣言";
    textView.qyParm_limitLength = @50;
    textView.qyParm_placeholderAlignment = NSTextAlignmentLeft;
    [view13 addSubview:textView];
    [textView whc_AutoSize:kScaleWidth(14) top:kScaleWidth(40) right:kScaleWidth(14) bottom:12];
    self.xuanyLab = textView;

    
    UIButton *saveBtn = [UIButton newBtnByPram:kWhiteColor font:kGlobelMediumFont(14) title:@"保存"];
    saveBtn.backgroundColor = kThemeColor;
    [self.view addSubview:saveBtn];
    saveBtn.layer.cornerRadius = 20;
    saveBtn.whc_CenterX(0).whc_BottomSpace(kScaleWidth(50)).whc_Size(240, 40);
    [saveBtn addTarget:self action:@selector(saveClick) forControlEvents:UIControlEventTouchUpInside];
    
}



@end
