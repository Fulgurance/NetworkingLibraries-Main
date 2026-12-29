class Target < ISM::Software

    def configure
        super

        runCmakeCommand(arguments:  "-DCMAKE_INSTALL_PREFIX=/usr                            \
                                    -DCMAKE_BUILD_TYPE=Release                              \
                                    -DCMAKE_INSTALL_DOCDIR=/usr/share/doc/#{versionName}    \
                                    -DKDSoap_QT6=ON                                         \
                                    #{sourcePath}",
                        path:       buildPath)
    end
    
    def build
        super

        runMakeCommand(path: buildPath)
    end
    
    def prepareInstallation
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install",
                    path:       buildPath)
    end

end
