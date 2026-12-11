//  代码地址: https://github.com/iphone5solo/QYCLA_PYPhotosView
//  代码地址: http://code4app.com/thread-8612-1-1.html

#if __has_include(<DACircularProgress/QYCLA_DALabeledCircularProgressView.h>)
#import <DACircularProgress/QYCLA_DALabeledCircularProgressView.h>
#else
#import "QYCLA_DALabeledCircularProgressView.h"
#endif

@interface QYCLA_PYProgressView : QYCLA_DALabeledCircularProgressView
    



- (void)qyParm_setProgress:(CGFloat)progress animated:(BOOL)animated;
    
@end
