
#import "QYCLA_DefaultPageController.h"
#import "QYCLA_CZHFileTool.h"
#import "QYCLA_CZHUploadFileTool.h"
#import <Photos/Photos.h>
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_ImagePickerController : QYCLA_DefaultPageController
@property (nonatomic, strong) NSMutableArray *selectedPhotos;
@property (nonatomic, strong) NSMutableArray *selectedAssets;
@property (nonatomic, strong) NSMutableArray *selectVideoPath;
@property (nonatomic, assign) BOOL browseByImagePicker;
@property (nonatomic, assign) BOOL uploadByself;
@property (nonatomic, assign) BOOL needShowHud;
@property (nonatomic, assign) NSInteger maxImagesCount;

@property (nonatomic, assign) BOOL allowPickingVideo;
@property (nonatomic, assign) BOOL allowPickingImage;
@property (nonatomic, assign) BOOL allowPickingOriginalPhoto;
@property (nonatomic, assign) BOOL allowPickingGif;
@property (nonatomic, assign) BOOL allowCrop;
@property (nonatomic, assign) CGRect cropRect;
@property (nonatomic, assign) BOOL needCircleCrop;
@property (nonatomic, assign) BOOL allowTakePicture;
@property (nonatomic, assign) BOOL needTakePhoto;
@property (nonatomic, assign) BOOL needTakeVideo;


- (void)qyFunc_takePhotoWithSuccessHandler:(void(^)(NSString *url, CGFloat imageWidth, CGFloat imageHeight))qySucHandler;

- (void)qyFunc_takePhotoWithSuccessHandler:(void(^)(NSString *url, CGFloat imageWidth, CGFloat imageHeight))qySucHandler qyFiaHandler:(void (^)(NSError *error))qyFiaHandler;

- (void)qyFunc_takePhotoWithSuccessHandler:(void(^)(NSString *url, CGFloat imageWidth, CGFloat imageHeight))qySucHandler qyFiaHandler:(void (^)(NSError *error))qyFiaHandler progressHandler:(void (^)(CGFloat progress))progressHandler;

- (void)qyFunc_showImagePickerControllerWithSuccessHandler:(void(^)(NSString *url, CGFloat imageWidth, CGFloat imageHeight))qySucHandler;

- (void)qyFunc_showImagePickerControllerWithSuccessHandler:(void(^)(NSString *url, CGFloat imageWidth, CGFloat imageHeight))qySucHandler qyFiaHandler:(void (^)(NSError *error))qyFiaHandler;

- (void)qyFunc_showImagePickerControllerWithSuccessHandler:(void(^)(NSString *url, CGFloat imageWidth, CGFloat imageHeight))qySucHandler qyFiaHandler:(void (^)(NSError *error))qyFiaHandler progressHandler:(void (^)(CGFloat progress))progressHandler;


- (void)qyFunc_showAndBrowseImagePickerControllerWithSelectImagesSuccessHandler:(void(^)(void))qyParm_selectImagessuccessHandler qyFiaHandler:(void (^)(NSError *error))qyFiaHandler;

- (void)qyFunc_previewPhotoOrVideoWithIndexPath:(NSIndexPath *)indexPath didFinishPickingPhotosHandler:(void (^)(NSArray<UIImage *> *qyParm_photos, NSArray *assets, BOOL isSelectOriginalPhoto))didFinishPickingPhotosHandler;

- (void)qyFunc_CershowImagePickerControllerWithSuccessHandler:(void(^)(NSString *url, CGFloat imageWidth, CGFloat imageHeight))qySucHandler qyFiaHandler:(void (^)(NSError *error))qyFiaHandler progressHandler:(void (^)(CGFloat progress))progressHandler;


@end

NS_ASSUME_NONNULL_END
