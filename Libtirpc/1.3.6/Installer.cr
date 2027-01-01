class Target < ISM::Software
    
    def configure
        super

        replaceFileText(path: "#{inSourceBuildPath}/src/Makefile.in",
                        text: "CFLAGS = @CFLAGS@",
                        newText: "CFLAGS = @CFLAGS@ -std=gnu17")

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr      \
                                 --sysconfdir=/etc   \
                                 --disable-static    \
                                 --disable-gssapi",
                     path: inSourceBuildPath)
    end
    
    def build
        super

        runMakeCommand(path: inSourceBuildPath)
    end
    
    def prepareInstallation
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install",
                    path:       inSourceBuildPath)
    end

end
