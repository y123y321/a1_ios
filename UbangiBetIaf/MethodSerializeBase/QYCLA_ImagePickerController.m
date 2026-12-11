#define MAX_COLUMN_NUMBER 4
#define MAX_IMAGES_COUNT 1
#import "QYCLA_ImagePickerController.h"
#import "TZImagePickerController.h"
#import <Photos/Photos.h>
#import "TZImageManager.h"
#import <UIKit/UIKit.h>
#import <MobileCoreServices/MobileCoreServices.h>
#import "QYCLA_Loading.h"
#import "QYCLA_YZEUploadProcessTool.h"

@interface QYCLA_ImagePickerController ()<TZImagePickerControllerDelegate, UIImagePickerControllerDelegate, UINavigationControllerDelegate>

@property (nonatomic, strong) UIImagePickerController *imagePickerVc;
@property (nonatomic, copy) void (^progressHandler)(CGFloat progress);
@property (nonatomic, copy) void (^qySucHandler)(NSString *url, CGFloat imageWidth, CGFloat imageHeight);
@property (nonatomic, copy) void (^qyFiaHandler)(NSError *error);
@property (nonatomic, copy) void (^qyParm_selectImagessuccessHandler)(void);

@end

@implementation QYCLA_ImagePickerController

- (instancetype)init {
    
    if (self = [super init]) {
        self.allowPickingImage = YES;
        self.allowPickingVideo = NO;
        self.allowPickingOriginalPhoto = YES;
        self.allowPickingGif = NO;
        self.allowCrop = NO;
        self.needCircleCrop = NO;
        self.maxImagesCount = 1;
        self.uploadByself = NO;
        self.needShowHud = NO;
        self.browseByImagePicker = NO;
        self.needTakePhoto = YES;
        self.needTakeVideo = NO;
        self.allowTakePicture = NO;

    }
    return self;
    
}
- (UIImagePickerController *)imagePickerVc {
    if (_imagePickerVc == nil) {
        _imagePickerVc = [[UIImagePickerController alloc] init];
        _imagePickerVc.delegate = self;
        _imagePickerVc.navigationBar.barTintColor = self.navigationController.navigationBar.barTintColor;
        _imagePickerVc.navigationBar.tintColor = self.navigationController.navigationBar.tintColor;
        _imagePickerVc.modalPresentationStyle = UIModalPresentationFullScreen;
        UIBarButtonItem *tzBarItem, *BarItem;
        if (@available(iOS 9, *)) {
            tzBarItem = [UIBarButtonItem appearanceWhenContainedInInstancesOfClasses:@[[TZImagePickerController class]]];
            BarItem = [UIBarButtonItem appearanceWhenContainedInInstancesOfClasses:@[[UIImagePickerController class]]];
        } else {
            tzBarItem = [UIBarButtonItem appearanceWhenContainedIn:[TZImagePickerController class], nil];
            BarItem = [UIBarButtonItem appearanceWhenContainedIn:[UIImagePickerController class], nil];
        }
        NSDictionary *titleTextAttributes = [tzBarItem titleTextAttributesForState:UIControlStateNormal];
        [BarItem setTitleTextAttributes:titleTextAttributes forState:UIControlStateNormal];
        
    }
    return _imagePickerVc;
}



- (NSMutableArray *)selectedPhotos {
    if (!_selectedPhotos) {
        _selectedPhotos = [NSMutableArray array];
    }
    return _selectedPhotos;
}

- (NSMutableArray *)selectedAssets {
    if (!_selectedAssets) {
        _selectedAssets = [NSMutableArray array];
    }
    return _selectedAssets;
}

- (NSMutableArray *)selectVideoPath {
    if (!_selectVideoPath) {
        _selectVideoPath = [NSMutableArray  array];
    }
    return _selectVideoPath;
}

- (BOOL)prefersStatusBarHidden {
    return NO;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    [self qyFunc_setProperty];

    
}



- (void)qyFunc_setProperty {
    
    if (self.uploadByself == YES) {
        self.needShowHud = NO;
    }
    
    if (self.allowPickingGif == YES) {
        self.allowCrop = NO;
    }
    
    if (self.allowCrop == NO) {
        self.needCircleCrop = NO;
    } else {
        self.allowPickingOriginalPhoto = NO;
    }
}

- (void)qyFunc_takePhotoWithSuccessHandler:(void(^)(NSString *url, CGFloat imageWidth, CGFloat imageHeight))qySucHandler {
    [self qyFunc_takePhotoWithSuccessHandler:qySucHandler qyFiaHandler:nil progressHandler:nil];
}

- (void)qyFunc_takePhotoWithSuccessHandler:(void(^)(NSString *url, CGFloat imageWidth, CGFloat imageHeight))qySucHandler qyFiaHandler:(void (^)(NSError *error))qyFiaHandler {
    [self qyFunc_takePhotoWithSuccessHandler:qySucHandler qyFiaHandler:qyFiaHandler progressHandler:nil];
}

- (void)qyFunc_takePhotoWithSuccessHandler:(void(^)(NSString *url, CGFloat imageWidth, CGFloat imageHeight))qySucHandler qyFiaHandler:(void (^)(NSError *error))qyFiaHandler progressHandler:(void (^)(CGFloat progress))progressHandler {
    
    self.browseByImagePicker = NO;
    
    self.qyFiaHandler = qyFiaHandler;
    
    self.qySucHandler = qySucHandler;
    
    self.progressHandler = progressHandler;
    
    kWeakObj(self);
    AVAuthorizationStatus authStatus = [AVCaptureDevice authorizationStatusForMediaType:AVMediaTypeVideo];
    if ((authStatus == AVAuthorizationStatusRestricted || authStatus == AVAuthorizationStatusDenied)) {
        UIAlertController *alertController = [UIAlertController alertControllerWithTitle:@"无法使用相机" message:@"请在iPhone的 设置-隐私-相机 中允许访问相机" preferredStyle:UIAlertControllerStyleAlert];
        UIAlertAction *cancelAct = [UIAlertAction actionWithTitle:@"取消" style:UIAlertActionStyleCancel handler:nil];
        [alertController addAction:cancelAct];
        UIAlertAction *settingAct = [UIAlertAction actionWithTitle:@"设置" style:UIAlertActionStyleDefault handler:^(UIAlertAction * _Nonnull action) {
            [[UIApplication sharedApplication] openURL:[NSURL URLWithString:UIApplicationOpenSettingsURLString]];
        }];
        [alertController addAction:settingAct];
        [self.navigationController presentViewController:alertController animated:YES completion:nil];
    } else if (authStatus == AVAuthorizationStatusNotDetermined) {
        [AVCaptureDevice requestAccessForMediaType:AVMediaTypeVideo completionHandler:^(BOOL granted) {
            if (granted) {
                dispatch_async(dispatch_get_main_queue(), ^{
                    kStrongObj(self);
                    [self qyFunc_takePhotoWithSuccessHandler:self.qySucHandler qyFiaHandler:self.qyFiaHandler progressHandler:self.progressHandler];
                });
            }
        }];
    }
    else {
        [self pushImagePickerController];
    }
}

- (void)qyFunc_showImagePickerControllerWithSuccessHandler:(void(^)(NSString *url, CGFloat imageWidth, CGFloat imageHeight))qySucHandler {
    [self qyFunc_showImagePickerControllerWithSuccessHandler:qySucHandler qyFiaHandler:nil progressHandler:nil];
}

- (void)qyFunc_showImagePickerControllerWithSuccessHandler:(void(^)(NSString *url, CGFloat imageWidth, CGFloat imageHeight))qySucHandler qyFiaHandler:(void (^)(NSError *error))qyFiaHandler {
    [self qyFunc_showImagePickerControllerWithSuccessHandler:qySucHandler qyFiaHandler:qyFiaHandler progressHandler:nil];
}

- (void)qyFunc_showImagePickerControllerWithSuccessHandler:(void(^)(NSString *url, CGFloat imageWidth, CGFloat imageHeight))qySucHandler qyFiaHandler:(void (^)(NSError *error))qyFiaHandler progressHandler:(void (^)(CGFloat progress))progressHandler {
    
    self.browseByImagePicker = NO;
    
    self.qyFiaHandler = qyFiaHandler;
    
    self.qySucHandler = qySucHandler;
    
    self.progressHandler = progressHandler;
    
    TZImagePickerController *imagePickerVc = [[TZImagePickerController alloc] initWithMaxImagesCount:self.maxImagesCount columnNumber:MAX_COLUMN_NUMBER delegate:self pushPhotoPickerVc:YES];
    imagePickerVc.isSelectOriginalPhoto = self.allowPickingOriginalPhoto;
    imagePickerVc.allowTakePicture = self.allowTakePicture;
    
    imagePickerVc.allowPickingVideo = self.allowPickingVideo;
    imagePickerVc.allowPickingImage = self.allowPickingImage;
    imagePickerVc.allowPickingOriginalPhoto = self.allowPickingOriginalPhoto;
    imagePickerVc.allowPickingGif = self.allowPickingGif;
    
    imagePickerVc.allowPickingMultipleVideo = self.allowPickingGif;
    imagePickerVc.statusBarStyle = UIStatusBarStyleLightContent;
    imagePickerVc.modalPresentationStyle = UIModalPresentationFullScreen;
    
    imagePickerVc.showSelectBtn = NO;
    imagePickerVc.allowCrop = self.allowCrop;
    imagePickerVc.needCircleCrop = self.needCircleCrop;
    if (!CGRectEqualToRect(CGRectZero, self.cropRect)) {
        imagePickerVc.cropRect = self.cropRect;
    }

              
    [self presentViewController:imagePickerVc animated:YES completion:nil];
    
}

- (void)qyFunc_showAndBrowseImagePickerControllerWithSelectImagesSuccessHandler:(void(^)(void))qyParm_selectImagessuccessHandler qyFiaHandler:(void (^)(NSError *error))qyFiaHandler {
    
    kLog(@"---maxImagesCount = %ld", (long)self.maxImagesCount);
    
    self.browseByImagePicker = YES;
    
    self.qyFiaHandler = qyFiaHandler;
    
    self.qyParm_selectImagessuccessHandler = qyParm_selectImagessuccessHandler;
    
    TZImagePickerController *imagePickerVc = [[TZImagePickerController alloc] initWithMaxImagesCount:self.maxImagesCount columnNumber:MAX_COLUMN_NUMBER delegate:self pushPhotoPickerVc:YES];
    
    if (self.maxImagesCount > 1) {
        imagePickerVc.selectedAssets = _selectedAssets;
    }
    
    imagePickerVc.isSelectOriginalPhoto = self.allowPickingOriginalPhoto;
    imagePickerVc.allowTakePicture = self.allowTakePicture;
    
    imagePickerVc.allowPickingVideo = self.allowPickingVideo;
    imagePickerVc.allowPickingImage = self.allowPickingImage;
    imagePickerVc.allowPickingOriginalPhoto = self.allowPickingOriginalPhoto;
    imagePickerVc.allowPickingGif = self.allowPickingGif;
    imagePickerVc.allowPickingMultipleVideo = self.allowPickingGif;
    
    imagePickerVc.statusBarStyle = UIStatusBarStyleLightContent;
    

    
    imagePickerVc.modalPresentationStyle = UIModalPresentationFullScreen;
    
    imagePickerVc.showSelectBtn = NO;
    imagePickerVc.allowCrop = self.allowCrop;
    imagePickerVc.needCircleCrop = self.needCircleCrop;
    if (!CGRectEqualToRect(CGRectZero, self.cropRect)) {
        imagePickerVc.cropRect = self.cropRect;
    }
    
    [self presentViewController:imagePickerVc animated:YES completion:nil];
    
}


- (void)qyFunc_previewPhotoOrVideoWithIndexPath:(NSIndexPath *)indexPath didFinishPickingPhotosHandler:(void (^)(NSArray<UIImage *> *qyParm_photos, NSArray *assets, BOOL isSelectOriginalPhoto))didFinishPickingPhotosHandler {
    
    
    PHAsset *asset = _selectedAssets[indexPath.item];
    BOOL qyParm_isVideo = NO;
    qyParm_isVideo = asset.mediaType == PHAssetMediaTypeVideo;
    if ([[asset valueForKey:kHMD("filename")] containsString:kHMD("GIF")] && self.allowPickingGif) {
        TZGifPhotoPreviewController *vc = [[TZGifPhotoPreviewController alloc] init];
        TZAssetModel *model = [TZAssetModel modelWithAsset:asset type:TZAssetModelMediaTypePhotoGif timeLength:@""];
        vc.model = model;
        [self presentViewController:vc animated:YES completion:nil];
    } else if (qyParm_isVideo) {
        TZVideoPlayerController *vc = [[TZVideoPlayerController alloc] init];
        TZAssetModel *model = [TZAssetModel modelWithAsset:asset type:TZAssetModelMediaTypeVideo timeLength:@""];
        vc.model = model;
        [self presentViewController:vc animated:YES completion:nil];
    } else {
        TZImagePickerController *imagePickerVc = [[TZImagePickerController alloc] initWithSelectedAssets:_selectedAssets selectedPhotos:_selectedPhotos index:indexPath.item];
        imagePickerVc.maxImagesCount = self.maxImagesCount;
        imagePickerVc.allowPickingGif = self.allowPickingGif;
        imagePickerVc.allowPickingOriginalPhoto = self.allowPickingOriginalPhoto;
        imagePickerVc.allowPickingMultipleVideo = self.allowPickingGif;
        
        imagePickerVc.isSelectOriginalPhoto = self.allowPickingOriginalPhoto;
        [imagePickerVc setDidFinishPickingPhotosHandle:^(NSArray<UIImage *> *qyParm_photos, NSArray *assets, BOOL isSelectOriginalPhoto) {
            self->_selectedPhotos = [NSMutableArray arrayWithArray:qyParm_photos];
            self->_selectedAssets = [NSMutableArray arrayWithArray:assets];
            self->_allowPickingOriginalPhoto = isSelectOriginalPhoto;
            if (didFinishPickingPhotosHandler) {
                didFinishPickingPhotosHandler(qyParm_photos,assets, isSelectOriginalPhoto);
            }
        }];
        

        [self presentViewController:imagePickerVc animated:YES completion:nil];
    }
    
}


- (void)pushImagePickerController {
    
    
    kWeakObj(self);
    [[TZLocationManager manager] startLocationWithSuccessBlock:^(NSArray<CLLocation *> *locations) {
        kStrongObj(self);
        
    } failureBlock:^(NSError *error) {
        
    }];
    
    
    UIImagePickerControllerSourceType sourceType = UIImagePickerControllerSourceTypeCamera;
    if ([UIImagePickerController isSourceTypeAvailable: UIImagePickerControllerSourceTypeCamera]) {
        self.imagePickerVc.sourceType = sourceType;
        
        NSMutableArray *mediaTypes = [NSMutableArray array];
        if (self.needTakeVideo == YES) {
            [mediaTypes addObject:(NSString *)kUTTypeMovie];
        }
        if (self.needTakePhoto == YES) {
            [mediaTypes addObject:(NSString *)kUTTypeImage];
        }
        if (mediaTypes.count) {
            _imagePickerVc.mediaTypes = mediaTypes;
        }
        
        [self presentViewController:_imagePickerVc animated:YES completion:nil];
    } else {
        kLog(@"模拟器中无法打开照相机,请在真机中使用");
    }
}
- (void)imagePickerController:(UIImagePickerController*)picker didFinishPickingMediaWithInfo:(NSDictionary *)info {
    [picker dismissViewControllerAnimated:YES completion:nil];
    NSString *type = [info objectForKey:UIImagePickerControllerMediaType];
    
    TZImagePickerController *tzImagePickerVc = [[TZImagePickerController alloc] initWithMaxImagesCount:self.maxImagesCount delegate:self];
    

    
    tzImagePickerVc.sortAscendingByModificationDate = YES;
    if ([type isEqualToString:kHMD("public.image")]) {

        
        [tzImagePickerVc showProgressHUD];
        UIImage *image = [info objectForKey:UIImagePickerControllerOriginalImage];
        
        kWeakObj(self);
        [[TZImageManager manager] savePhotoWithImage:image location:nil completion:^(PHAsset *asset, NSError *error){
            kStrongObj(self);
            if (error) {
                [tzImagePickerVc hideProgressHUD];
                kLog(@"图片保存失败 %@",error);
            } else {
                
                TZAssetModel *assetModel = [[TZImageManager manager] createModelWithAsset:asset];
                
                if (self.allowCrop) {
                    TZImagePickerController *imagePicker = [[TZImagePickerController alloc] initCropTypeWithAsset:assetModel.asset photo:image completion:^(UIImage *cropImage, id asset) {
                        [self cameraPhotoImageWithAddedAsset:asset image:cropImage];
                    }];
                    
                    if (!CGRectEqualToRect(CGRectZero, self.cropRect)) {
                        imagePicker.cropRect = self.cropRect;
                    }
                    imagePicker.allowPickingImage = YES;
                    imagePicker.needCircleCrop = self.needCircleCrop;

                    
                    
                    [self presentViewController:imagePicker animated:YES completion:nil];
                } else {
                    [self cameraPhotoImageWithAddedAsset:assetModel.asset image:image];
                }
            }
        }];
    } else if ([type isEqualToString:kHMD("public.movie")]) {

        NSURL *qyParm_videoUrl = [info objectForKey:UIImagePickerControllerMediaURL];
        if (qyParm_videoUrl) {
            [[TZImageManager manager] saveVideoWithUrl:qyParm_videoUrl location:nil completion:^(PHAsset *asset, NSError *error) {
                [tzImagePickerVc hideProgressHUD];
                if (!error) {
                    TZAssetModel *assetModel = [[TZImageManager manager] createModelWithAsset:asset];
                    [[TZImageManager manager] getPhotoWithAsset:assetModel.asset completion:^(UIImage *photo, NSDictionary *info, BOOL isDegraded) {
                        if (!isDegraded && photo) {
                            [self refreshCollectionViewWithAddedAsset:assetModel.asset image:photo];
                        }
                    }];
                }
            }];
        }
    }
}

- (void)refreshCollectionViewWithAddedAsset:(PHAsset *)asset image:(UIImage *)image {
    [_selectedAssets addObject:asset];
    [_selectedPhotos addObject:image];
    
    kWeakObj(self);
    

    
    [[QYCLA_Loading shareInstance] qyFunc_showLoading];
    
    [[TZImageManager manager] getVideoOutputPathWithAsset:asset presetName:AVAssetExportPreset640x480 success:^(NSString *outputPath) {
        kStrongObj(self);
        
        [[QYCLA_Loading shareInstance] qyFunc_hideLoading];
    
        kLog(@"视频导出到本地完成,沙盒路径为:%@",outputPath);
        
        self.selectVideoPath = [NSMutableArray arrayWithArray:@[outputPath]];
        
        if (self.browseByImagePicker == YES) {
            if (self.qyParm_selectImagessuccessHandler) {
                self.qyParm_selectImagessuccessHandler();
            }
        } else {
            [self qyFunc_uploadVideoWithSelectAsset:asset originalFilePath:outputPath];
        }
        
    } failure:^(NSString *errorMessage, NSError *error) {
        
        [[QYCLA_Loading shareInstance] qyFunc_hideLoading];
        
        kLog(@"视频导出失败:%@,error:%@",errorMessage, error);
    }];
}

- (void)cameraPhotoImageWithAddedAsset:(id)asset image:(UIImage *)image {
    
    _selectedPhotos = [NSMutableArray arrayWithArray:@[image]];
    _selectedAssets = [NSMutableArray arrayWithArray:@[asset]];
    _selectVideoPath = [NSMutableArray arrayWithArray:@[]];;
    if ([asset isKindOfClass:[PHAsset class]]) {
        PHAsset *phAsset = asset;
        kLog(@"location:%@",phAsset.location);
    }
    
    if (self.browseByImagePicker == YES) {
        if (self.qyParm_selectImagessuccessHandler) {
            self.qyParm_selectImagessuccessHandler();
        }
    } else {
        [self qyFunc_uploadNormalPhoto];
    }
}

- (void)imagePickerControllerDidCancel:(UIImagePickerController *)picker {
    if ([picker isKindOfClass:[UIImagePickerController class]]) {
        
        [picker dismissViewControllerAnimated:YES completion:nil];
        
        if (self.qyFiaHandler) {
            self.qyFiaHandler(nil);
        }
    }
}



- (void)tz_imagePickerControllerDidCancel:(TZImagePickerController *)picker {
    
    if (self.qyFiaHandler) {
        self.qyFiaHandler(nil);
    }
    
}





- (void)imagePickerController:(TZImagePickerController *)picker didFinishPickingPhotos:(NSArray<UIImage *> *)qyParm_photos sourceAssets:(NSArray *)assets isSelectOriginalPhoto:(BOOL)isSelectOriginalPhoto infos:(NSArray<NSDictionary *> *)qyParm_infos {
    _selectedPhotos = [NSMutableArray arrayWithArray:qyParm_photos];
    _selectedAssets = [NSMutableArray arrayWithArray:assets];
    _selectVideoPath = [NSMutableArray arrayWithArray:@[]];;
    
    if (self.browseByImagePicker == YES) {
        if (self.qyParm_selectImagessuccessHandler) {
            self.qyParm_selectImagessuccessHandler();
        }
    } else {
        [self qyFunc_uploadNormalPhoto];
    }
}




- (void)qyFunc_uploadNormalPhoto {
    
    NSInteger count = MIN(self.selectedPhotos.count, self.selectedAssets.count);
    
    for (NSInteger i = 0; i < count; i++) {
        
        UIImage *qyParm_selectImage = self.selectedPhotos[i];
        
        PHAsset *selectAsset = self.selectedAssets[i];
   
        [self qyFunc_uploadImageWithSelectIamge:qyParm_selectImage imageAsset:selectAsset];
        
    }
    
}

- (void)qyFunc_uploadImageWithSelectIamge:(UIImage *)qyParm_selectImage imageAsset:(PHAsset *)imageAsset {
    
    NSString *imageFileName = [imageAsset valueForKey:kHMD("filename")];


    
    BOOL qyParm_isGif = [[imageFileName lowercaseString] containsString:kHMD("gif")];


    if (qyParm_isGif) {

        [QYCLA_YZEUploadProcessTool qyParm_isGifWithPhAsset:imageAsset animatedImage:qyParm_selectImage processSuccessHandler:^(NSString * _Nonnull newFilePath) {
            
            [self qyFunc_uploadImageWithSelectImage:qyParm_selectImage imageFilePath:newFilePath];

        }];
    } else {
        
        [QYCLA_CZHFileTool qyFunc_writeImageToFileWithImage:qyParm_selectImage imageFileName:imageFileName successBlock:^(NSString * _Nonnull newFilePath) {
            
            [self qyFunc_uploadImageWithSelectImage:qyParm_selectImage imageFilePath:newFilePath];

        }];
    }
}






- (void)imagePickerController:(TZImagePickerController *)picker didFinishPickingVideo:(UIImage *)qyParm_coverImage sourceAssets:(id)asset {
    _selectedPhotos = [NSMutableArray arrayWithArray:@[qyParm_coverImage]];
    _selectedAssets = [NSMutableArray arrayWithArray:@[asset]];
    kWeakObj(self);
    
    [[QYCLA_Loading shareInstance] qyFunc_showLoading];
    
    
    [[TZImageManager manager] getVideoOutputPathWithAsset:asset presetName:AVAssetExportPreset640x480 success:^(NSString *outputPath) {
        kStrongObj(self);
        
        [[QYCLA_Loading shareInstance] qyFunc_hideLoading];
        
        
        kLog(@"视频导出到本地完成,沙盒路径为:%@",outputPath);
        
        self.selectVideoPath = [NSMutableArray arrayWithArray:@[outputPath]];
        
        if (self.browseByImagePicker == YES) {
            if (self.qyParm_selectImagessuccessHandler) {
                self.qyParm_selectImagessuccessHandler();
            }
        } else {
            [self qyFunc_uploadVideoWithSelectAsset:asset originalFilePath:outputPath];
        }
        
    } failure:^(NSString *errorMessage, NSError *error) {
        
        [[QYCLA_Loading shareInstance] qyFunc_hideLoading];
        
        kLog(@"视频导出失败:%@,error:%@",errorMessage, error);
    }];
    
}

- (void)qyFunc_uploadVideoWithSelectAsset:(PHAsset *)selectAsset originalFilePath:(NSString *)originalFilePath {
    
    NSString *fileName = [selectAsset valueForKey:kHMD("filename")];


    
    [QYCLA_CZHFileTool qyFunc_writeVideoToFileVideoFileName:fileName qyParm_localPath:originalFilePath successBlock:^(NSString * _Nonnull newFilePath) {
        if (self.uploadByself == YES) {
            
            if (self.qySucHandler) {
                self.qySucHandler(newFilePath, 0, 0);
            }
            
        } else {
            
            [self qyParm_uploadFileWithFilePath:newFilePath fileType:CZHUploadFileVideo];
        }
    }];
}





- (void)imagePickerController:(TZImagePickerController *)picker didFinishPickingGifImage:(UIImage *)animatedImage sourceAssets:(id)asset {
    
    _selectedPhotos = [NSMutableArray arrayWithArray:@[animatedImage]];
    _selectedAssets = [NSMutableArray arrayWithArray:@[asset]];
    _selectVideoPath = [NSMutableArray arrayWithArray:@[]];;
    
    if (self.browseByImagePicker == YES) {
        if (self.qyParm_selectImagessuccessHandler) {
            self.qyParm_selectImagessuccessHandler();
        }
    } else {
        [self qyFunc_uploadGifPhotoWithSelectAsset:asset animatedImage:animatedImage];
    }
}

- (void)qyFunc_uploadGifPhotoWithSelectAsset:(PHAsset *)selectAsset animatedImage:(UIImage *)animatedImage {
    
    [self qyParm_isGifWithPhAsset:selectAsset animatedImage:animatedImage];
    
}

- (void)qyParm_isGifWithPhAsset:(PHAsset *)asset animatedImage:(UIImage *)animatedImage{
    
    [QYCLA_YZEUploadProcessTool qyParm_isGifWithPhAsset:asset animatedImage:animatedImage processSuccessHandler:^(NSString * _Nonnull photoPath) {

        [self qyFunc_uploadImageWithSelectImage:animatedImage imageFilePath:photoPath];

    }];
    

}

- (void)qyFunc_uploadImageWithSelectImage:(UIImage *)qyParm_selectImage imageFilePath:(NSString *)imageFilePath {
    
    if (self.uploadByself == YES) {
        
        if (self.qySucHandler) {
            self.qySucHandler(imageFilePath, qyParm_selectImage.size.width, qyParm_selectImage.size.height);
        }
        
    } else {
        
        [self qyParm_uploadFileWithFilePath:imageFilePath fileType:CZHUploadFilePhoto];
    }
}

- (void)qyParm_uploadFileWithFilePath:(NSString *)newFilePath fileType:(CZHUploadFileType)fileType {
    
    [[QYCLA_CZHUploadFileTool shareInstance] qyFunc_asyncUploadFileWithFilePath:newFilePath type:fileType qySucHandler:^(NSString * _Nonnull qyParm_urlString) {
        kLog(@"----imagepicker上传成功--%@", qyParm_urlString);
        if (self.qySucHandler) {
            self.qySucHandler(qyParm_urlString, 0, 0);
        }
    }  qyFiaHandler:^(NSError * _Nonnull error) {
        kLog(@"----imagepicker上传失败--%@", error);
        
        if (self.qyFiaHandler) {
            self.qyFiaHandler(error);
        }
        
    } progressHandler:^(CGFloat progress) {
        kLog(@"----imagepicker上传进度--%f", progress);
        
        if (self.progressHandler) {
            self.progressHandler(progress);
        }
        
    } showLoading:true];
    
}


- (BOOL)isAlbumCanSelect:(NSString *)albumName result:(id)result {
    



    return YES;
}

- (BOOL)isAssetQyParm_canSelect:(id)asset {
    
    return YES;
}




- (void)dealloc {
    kLog(@"销毁了---%@",self);
    
}


- (void)qyFunc_CershowImagePickerControllerWithSuccessHandler:(void(^)(NSString *url, CGFloat imageWidth, CGFloat imageHeight))qySucHandler qyFiaHandler:(void (^)(NSError *error))qyFiaHandler progressHandler:(void (^)(CGFloat progress))progressHandler{

    
    self.browseByImagePicker = NO;
    
    self.qyFiaHandler = qyFiaHandler;
    
    self.qySucHandler = qySucHandler;
    
    self.progressHandler = progressHandler;
    
    TZImagePickerController *imagePickerVc = [[TZImagePickerController alloc] initWithMaxImagesCount:self.maxImagesCount columnNumber:MAX_COLUMN_NUMBER delegate:self pushPhotoPickerVc:YES];
    imagePickerVc.isSelectOriginalPhoto = self.allowPickingOriginalPhoto;
    imagePickerVc.allowTakePicture = self.allowTakePicture;
    
    imagePickerVc.allowPickingVideo = self.allowPickingVideo;
    imagePickerVc.allowPickingImage = self.allowPickingImage;
    imagePickerVc.allowPickingOriginalPhoto = self.allowPickingOriginalPhoto;
    imagePickerVc.allowPickingGif = self.allowPickingGif;
    imagePickerVc.allowPickingMultipleVideo = self.allowPickingGif;
    imagePickerVc.statusBarStyle = UIStatusBarStyleLightContent;
    imagePickerVc.modalPresentationStyle = UIModalPresentationFullScreen;
    
    imagePickerVc.showSelectBtn = NO;
    imagePickerVc.allowCrop = self.allowCrop;
    imagePickerVc.needCircleCrop = self.needCircleCrop;
    if (!CGRectEqualToRect(CGRectZero, self.cropRect)) {
        imagePickerVc.cropRect = self.cropRect;
    }

              
    [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] presentViewController:imagePickerVc animated:YES completion:nil];
    
}


@end

 









