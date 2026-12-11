
#import "QYCLA_AddMusicDirectionController.h"

@interface QYCLA_AddMusicDirectionController ()
@property (nonatomic, weak) UIScrollView *scrollView;
@property (nonatomic, weak) UIImageView *qyParm_directionImageView;
@property (nonatomic, weak) UILabel *qyParm_tipsLabel;
@end

@implementation QYCLA_AddMusicDirectionController

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    
    
    self.scrollView.frame = self.view.bounds;
    
    
    UIImage *image = self.qyParm_directionImageView.image;
    
     CGFloat directionImageViewX = 0;
     CGFloat directionImageViewW = self.view.width - directionImageViewX * 2;
    CGFloat directionImageViewH = 0;
    if (image) {
        directionImageViewH = image.size.height * directionImageViewW / image.size.width;
    }

    CGFloat directionImageViewY = 0;

    self.qyParm_directionImageView.frame = CGRectMake(directionImageViewX, directionImageViewY, directionImageViewW, directionImageViewH);
    
    
    CGFloat tipsLabelX = kScaleWidth(15);
    CGFloat tipsLabelY = self.qyParm_directionImageView.bottom;
    CGFloat tipsLabelW = self.view.width - tipsLabelX * 2;
    
    CGFloat tipsLabelH = [self.qyParm_tipsLabel.text qyFunc_sizeWithFont:self.qyParm_tipsLabel.font maxW:tipsLabelW].height + kScaleWidth(30);
    self.qyParm_tipsLabel.frame = CGRectMake(tipsLabelX, tipsLabelY, tipsLabelW, tipsLabelH);
    
    self.scrollView.contentSize = CGSizeMake(0, self.qyParm_tipsLabel.bottom);
    
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = kColor(0xffffff);
    
    UIScrollView *scrollView = [[UIScrollView alloc] init];
    scrollView.bounces = NO;
    [self.view addSubview:scrollView];
    self.scrollView = scrollView;
    
    UIImage *image = [QYCLA_Image qyFunc_imageNamed:kHMD("music_itunes_connect")];

    UIImageView *qyParm_directionImageView = [[UIImageView alloc] init];
    qyParm_directionImageView.image = image;
    qyParm_directionImageView.contentMode = UIViewContentModeScaleAspectFit;
    [scrollView addSubview:qyParm_directionImageView];
    self.qyParm_directionImageView = qyParm_directionImageView;
    
    
}

@end
