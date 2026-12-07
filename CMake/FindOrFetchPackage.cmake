# Copyright 2026 Yan01h
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#     http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

include(FetchContent)

macro(find_or_fetch_package lib)
    set(options "")
    set(oneValueArgs REPOSITORY TAG SUBDIR)
    set(multiValueArgs "")

    cmake_parse_arguments(
        fetch_package
        "${options}"
        "${oneValueArgs}"
        "${multiValueArgs}"
        ${ARGN}
    )

    find_package(${lib} QUIET)

    if (NOT ${lib}_FOUND)
        set(
            fetch_args
            GIT_REPOSITORY ${fetch_package_REPOSITORY}
            GIT_TAG ${fetch_package_TAG}
            GIT_SHALLOW 1
        )

        if (fetch_package_SUBDIR)
            list(APPEND fetch_args SOURCE_SUBDIR ${fetch_package_SUBDIR})
        endif ()

        FetchContent_Declare(${lib} ${fetch_args})
        message(STATUS "${lib} not found! Fetching from git repository...")
        FetchContent_MakeAvailable(${lib})
        message(STATUS "${lib} not found! Fetching from git repository... Done")
    else ()
        message(STATUS "${lib} installed on system!")
    endif ()
endmacro()
