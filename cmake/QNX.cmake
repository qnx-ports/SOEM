# This software is dual-licensed under GPLv3 and a commercial
# license. See the file LICENSE.md distributed with this software for
# full license information.

set(BUILD_TESTS FALSE)

target_sources(soem PRIVATE
  osal/qnx/osal.c
  osal/qnx/osal_defs.h
  oshw/qnx/oshw.c
  oshw/qnx/oshw.h
  oshw/qnx/nicdrv.c
  oshw/qnx/nicdrv.h
  )

target_include_directories(soem PUBLIC
  $<BUILD_INTERFACE:${CMAKE_SOURCE_DIR}/osal/qnx>
  $<BUILD_INTERFACE:${CMAKE_SOURCE_DIR}/oshw/qnx>
  $<INSTALL_INTERFACE:include/soem>
  )

add_definitions(-Wall -Wextra -Werror)

target_link_libraries(soem PUBLIC pcap socket)

install(FILES
  osal/qnx/osal_defs.h
  oshw/qnx/nicdrv.h
  DESTINATION include/soem
  )
