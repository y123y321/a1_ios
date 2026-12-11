
#import "QYCLA_XZAppealVC.h"
#import "QYCLA_PublicLabel.h"
#import "QYCLA_OrderModel.h"
#import "UITextView+XZTextView.h"
#import "QYCLA_SkillModel.h"
#import "QYCLA_XZListSeletedView.h"
#import "LEEAlert.h"
#import "PYPhotoBrowser.h"
#import "QYCLA_Loading.h"

static NSInteger maxImgCount = 6;

@interface QYCLA_XZAppealVC ()<PYPhotosViewDelegate>

@property (weak, nonatomic) IBOutlet QYCLA_PublicLabel *qyParm_reson;
@property (weak, nonatomic) IBOutlet UITextView *textView;

@property (nonatomic, strong) QYCLA_XZListSeletedView *qyParm_selectView;
@property (nonatomic, strong) NSMutableArray *qyParm_titleArr;
@property (weak, nonatomic) IBOutlet QYCLA_PYPhotosView *qyParm_pyphotoView;
@property (weak, nonatomic) IBOutlet NSLayoutConstraint *pH;
@property (weak, nonatomic) IBOutlet NSLayoutConstraint *bottom_H;

@property (nonatomic, strong) NSMutableArray *qyParm_photoArray;

@property (weak, nonatomic) IBOutlet UIImageView *qyParm_rightImg;
@end

@implementation QYCLA_XZAppealVC

- (void)viewDidLoad {
    [super viewDidLoad];
    
    [self setupUI];
    [self initData];
}
- (void)setupUI {
    
    self.gk_navTitle = @"申诉";
    self.textView.placeholder = @"请输入您的申诉内容";
    self.textView.qyParm_limitLength = @100;
    _qyParm_pyphotoView.qyParm_photosMaxCol = 4;
    _qyParm_pyphotoView.imagesMaxCountWhenWillCompose = maxImgCount;
    _qyParm_pyphotoView.delegate = self;
    
    self.bottom_H.constant = kScaleWidth(128);
    
}

- (void)initData {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("technician/order/configReason") pamameters:@{@"category" : kHMD("appeal")} qySucHandler:^(id  _Nonnull responseObject) {



        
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


- (IBAction)qyParm_cilkAction:(id)sender {
    LEEAlert.actionsheet.config.
     LeeActionSheetBackgroundColor([UIColor whiteColor]).
     LeeHeaderColor([UIColor clearColor]).
     LeeHeaderInsets(UIEdgeInsetsMake(0, 0, 0, 0)).
     LeeActionSheetBottomMargin(0).
     LeeCustomView(self.qyParm_selectView).
     LeeMaxWidth(kWidth).
     LeeShow();
}
- (IBAction)sumbit:(id)sender {
    
    if ([_qyParm_reson.text isEqualToString:@"请选择"]) {
        [Toast showTipsViewWithString:@"请选择申诉原因"];
        return;
    }
    
    if (!_textView.text.isNotBlank) {
        [Toast showTipsViewWithString:@"请输入申诉说明"];
        return;
    }
    
    if (self.selectedPhotos == nil || self.selectedPhotos.count == 0) {
        [Toast showTipsViewWithString:@"请上传服务凭证"];
        return;
    }
    
    [self ttz_uploadImage];
}

- (void)ss {
    
    NSDictionary *qyParm_dict = @{
        @"order_id" : _qyParm_orderModel.order_id,
        @"appeal_reason" : _qyParm_reson.text,
        @"appeal_remark" : _textView.text,
        @"appeal_images" : [self.qyParm_photoArray componentsJoinedByString:@","]
    };
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("technician/order/appeal") pamameters:qyParm_dict qySucHandler:^(id  _Nonnull responseObject) {

        
        if (_qyParm_RefeshBack) {
            _qyParm_RefeshBack();
        }
        [self.navigationController popViewControllerAnimated:YES];
        
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } qyParm_endRefresh:^{
        
    } showLoading:YES];
    
}

- (void)ttz_uploadImage {
    
    NSInteger assetCount = self.selectedAssets.count;
    
    dispatch_group_t group = dispatch_group_create();
    
    [[QYCLA_Loading shareInstance] qyFunc_showLoading];
    
    for (NSInteger i = 0; i < assetCount; i++) {
        
        
        dispatch_group_enter(group);
        
        dispatch_group_async(group, dispatch_get_global_queue(0, 0), ^{
            
            UIImage *qyParm_selectImage = self.selectedPhotos[i];
            
            PHAsset *selectAsset = self.selectedAssets[i];
            
            NSString *fileName = [selectAsset valueForKey:kHMD("filename")];


            
            [self ttz_writeImageToLocalWithImage:qyParm_selectImage fileName:fileName group:group];
            
            
        });
    }
    
    dispatch_group_notify(group, dispatch_get_main_queue(), ^{
        [[QYCLA_Loading shareInstance] qyFunc_hideLoading];
        [self ss];
    });
    
}

- (void)ttz_writeImageToLocalWithImage:(UIImage *)image fileName:(NSString *)fileName group:(dispatch_group_t)group {
    
    [QYCLA_CZHFileTool qyFunc_writeImageToFileWithImage:image imageFileName:fileName successBlock:^(NSString * _Nonnull newFilePath) {
        
        [self ttz_uploadFileWithFilePath:newFilePath type:CZHUploadFilePhoto group:group];
    } qyFiaHandler:^{
        dispatch_group_leave(group);
    }];
}

- (void)ttz_uploadFileWithFilePath:(NSString *)filePath type:(CZHUploadFileType)type group:(dispatch_group_t)group {
    
    
    [[QYCLA_CZHUploadFileTool shareInstance] qyFunc_asyncUploadFileWithFilePath:filePath type:type qySucHandler:^(NSString * _Nonnull qyParm_urlString) {
        kLog(@"----imagepicker上传成功--%@", qyParm_urlString);
        dispatch_group_leave(group);
        if (type == CZHUploadFilePhoto) {
            [self.qyParm_photoArray addObject:qyParm_urlString];
        }
        
    }  qyFiaHandler:^(NSError * _Nonnull error) {
        kLog(@"----imagepicker上传失败--%@", error);
        
        dispatch_group_leave(group);
        
    } progressHandler:^(CGFloat progress) {
        kLog(@"----imagepicker上传进度--%f", progress);
    } showLoading:true];
    
}


- (void)qyParm_photosView:(QYCLA_PYPhotosView *)qyParm_photosView didAddImageClickedWithImages:(NSMutableArray *)images {
    
    self.maxImagesCount = maxImgCount;
    self.allowPickingImage = YES;
    self.allowPickingVideo = NO;
    kWeakObj(self);
    [self qyFunc_showAndBrowseImagePickerControllerWithSelectImagesSuccessHandler:^{
        
        kStrongObj(self);
        
        self.qyParm_pyphotoView.images = self.selectedPhotos;
        self.pH.constant = [self.qyParm_pyphotoView qyParm_sizeWithPhotoCount:self.selectedPhotos.count  qyParm_photosState:0].height + 20;
        self.bottom_H.constant = self.pH.constant + 50;
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
}

- (QYCLA_XZListSeletedView *)qyParm_selectView {
    if (!_qyParm_selectView) {
        _qyParm_selectView = [[QYCLA_XZListSeletedView alloc] initWithTitle:@"申诉原因" isShowVoicTitle:NO];
        _qyParm_selectView.size = CGSizeMake(kWidth, kScaleWidth(250));
        [_qyParm_selectView qyFunc_cornerByRoundingCorners:(UIRectCornerTopLeft | UIRectCornerTopRight) cornerRadius:kScaleWidth(10)];
        kWeakObj(self);
        _qyParm_selectView.qyParm_SeletedCallBack = ^(NSString * _Nonnull seletedRson) {
            kStrongObj(self);
            self.qyParm_reson.text = seletedRson;
            [LEEAlert closeWithCompletionBlock:nil];
        };
    }
    return _qyParm_selectView;
}


- (NSMutableArray *)qyParm_titleArr {
    if (!_qyParm_titleArr) {
        _qyParm_titleArr = [@[] mutableCopy];
    }
    return _qyParm_titleArr;
}

- (NSMutableArray *)qyParm_photoArray {
    if (!_qyParm_photoArray) {
        _qyParm_photoArray = [NSMutableArray array];
    }
    return _qyParm_photoArray;
}


@end
