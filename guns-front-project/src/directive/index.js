/**
 * 全局指令
 * @param app
 */

// directive/index.js
import Focus from './Focus';
import { imgLazyLoad } from './Lazy';
export default(app) => {
  Focus(app)
  imgLazyLoad(app)
}

