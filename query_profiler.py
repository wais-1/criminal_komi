
# import time
# import logging
# from functools import wraps

# logger = logging.getLogger("criminal11_app")

# SLOW_QUERY_LIMIT = 0.5


# def profile_query(func):
#     @wraps(func)
#     def wrapper(*args, **kwargs):
#         start_time = time.perf_counter()

#         try:
#             return func(*args, **kwargs)
#         finally:
#             elapsed = time.perf_counter() - start_time

#             if elapsed >= SLOW_QUERY_LIMIT:
#                 logger.warning(
#                     "Медленный запрос: %s | Время: %.3f сек.",
#                     func.__name__,
#                     elapsed
#                 )
#             else:
#                 logger.info(
#                     "Запрос: %s | Время: %.3f сек.",
#                     func.__name__,
#                     elapsed
#                 )

#     return wrapper
