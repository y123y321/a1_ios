
#import <UIKit/UIKit.h>
#define TFaceView_Height 180
#define TFaceView_Margin 8
#define TFaceView_Page_Padding 15
#define TFaceView_Page_Height 30
#define TFaceView_Line_Height 0.5

@interface YZEFaceCellData : NSObject
@property (nonatomic, strong) NSString *name;
@property (nonatomic, strong) NSString *path;
@end

@interface YZEFaceCell : UICollectionViewCell
@property (nonatomic, strong) UIImageView *qyParm_face;
- (void)setData:(YZEFaceCellData *)data;
@end


@class QYCLA_FaceView;
@protocol YZEFaceViewDelegate <NSObject>
- (void)qyParm_faceView:(QYCLA_FaceView *)qyParm_faceView scrollToFaceGroupIndex:(NSInteger)index;
- (void)qyParm_faceView:(QYCLA_FaceView *)qyParm_faceView didSelectItemAtIndexPath:(NSIndexPath *)indexPath;
- (void)qyFunc_faceViewDidBackDelete:(QYCLA_FaceView *)qyParm_faceView;
@end

@interface YZEFaceGroup : NSObject
@property (nonatomic, assign) int qyParm_groupIndex;
@property (nonatomic, strong) NSString *qyParm_groupPath;
@property (nonatomic, assign) int rowCount;
@property (nonatomic, assign) int itemCountPerRow;
@property (nonatomic, strong) NSMutableArray *qyParm_faces;
@property (nonatomic, assign) BOOL needBackDelete;
@property (nonatomic, strong) NSString *qyParm_menuPath;
@end
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_FaceView : UIView
@property (nonatomic, strong) UIView *qyParm_lineView;
@property (nonatomic, strong) UICollectionView *qyParm_faceCollectionView;
@property (nonatomic, strong) UICollectionViewFlowLayout *qyParm_faceFlowLayout;
@property (nonatomic, strong) UIPageControl *pageControl;
@property (nonatomic, weak) id<YZEFaceViewDelegate> delegate;
- (void)scrollToFaceGroupIndex:(NSInteger)index;
- (void)setData:(NSMutableArray *)data;
@end

NS_ASSUME_NONNULL_END
