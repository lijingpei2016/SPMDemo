//
//  JP_JoinRoomModuleProtocol.h
//  JP_JoinRoomKit（OC 子模块）
//

#import <UIKit/UIKit.h>

@protocol JP_JoinRoomModuleProtocol <NSObject>

/// 进房动画容器视图控制器（宿主需 `addChild` / `didMove`；根 view 不响应手势）
- (UIViewController *)animationViewControllerWithFrame:(CGRect)frame;

- (void)playAnimationWithUsername:(NSString *)username duration:(NSTimeInterval)duration completion:(void (^ _Nullable)(void))completion;

@end
