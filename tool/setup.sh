## setup.sh
#####################################
# chmod +x setup.sh
# ./setup.sh
#
# Builds AFL++ (with DifFuzz/WCA cost-model patches), the Kelinci interface,
# and the Kelinci instrumentor for Java bytecode.
#

trap "exit" INT

# Build AFL++ (the DifFuzz-patched version).
echo "Build AFL++.."
cd ./AFLplusplus/
make clean
make -j$(nproc) 2>&1 | tail -5
cd ..
echo ""

# Build interface program (Kelinci <-> AFL bridge).
echo "Build interface program.."
cd ./fuzzerside
make clean
make -s
cd ..
echo ""

# Build Kelinci server and instrumentor.
echo "Build Kelinci and instrumentor"
cd ./instrumentor
gradle clean
gradle build
cd ..
echo ""

echo "Done."
