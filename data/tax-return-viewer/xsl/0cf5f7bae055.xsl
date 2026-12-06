<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
 <xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:template name="BieuNguDatNuoc">
		<xsl:param name="mauTKhai_"/>
		<xsl:param name="moTaBieuMau_"/>
		<xsl:param name="ttkthue_"/>
		<xsl:param name="ghuchuTK_"/>
		<tr>
			<td style="width:80%;text-align:center">
				<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
				<br/>-------------------------
            </td>
			<td style="width:17% ; vertical-align: top;" rowSpan="5" align="top">
				<div class="bieu_mau_div">
					<div>Mẫu số: <b>
							<xsl:value-of select="$mauTKhai_"/>
						</b>
						<br/>
						<span class="mtatentkhai" style="font-size:9pt">(<xsl:value-of select="$moTaBieuMau_"/>) </span>
					</div>
				</div>
			</td>
		</tr>
		<tr>
			<td class="tentkhai">
				<xsl:value-of select="translate($ttkthue_/TKhaiThue/tenTKhai,$smallcase,$uppercase)"/>
			</td>
		</tr>
		<tr>
			<td class="mtatentkhai">
				<div style="width:80% ">
					<xsl:value-of select="$ghuchuTK_"/>
				</div>
			</td>
			<td/>
		</tr>
	</xsl:template><xsl:template name="tkhaiHeader_04_TKQT_TNCN_TT89">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table>
				<xsl:call-template name="BieuNguDatNuoc">
					<xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
					<xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
					<xsl:with-param name="ttkthue_" select="$ttkthue"/>
					<xsl:with-param name="ghuchuTK_" select="$ghuchuTK"/>
				</xsl:call-template>
				<tr>
					<td class="align-c">
						<b>[01] Kỳ tính thuế: </b>
						<xsl:if test="$kieuKy='D'">Lần phát sinh
							<xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/><br/>
						</xsl:if>
					</td>
				</tr>
				<tr>
					<td class="align-c">
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">
							<b>[02]</b> Lần đầu: [X] <b>[03] </b>Bổ sung  lần thứ: [ ]
                        </xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">
							<b>[02]</b> Lần đầu: [ ] <b>[03] </b>Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]
                        </xsl:if>
					</td>
				</tr>
				<tr>
					<td class="align-l">
						<xsl:if test="$tkchinh/Header/caNhan_NhanTKQT_KhongLaBDS= 'true'"> [X] Cá nhân nhận thừa kế, quà tặng không phải bất động sản
						</xsl:if>
						<xsl:if test="$tkchinh/Header/caNhan_NhanTKQT_KhongLaBDS= 'false'">[ ] Cá nhân nhận thừa kế, quà tặng không phải bất động sản
						</xsl:if>
						<xsl:if test="$tkchinh/Header/caNhan_NhanTKQT_KhongLaBDS= '1'"> [X] Cá nhân nhận thừa kế, quà tặng không phải bất động sản
						</xsl:if>
						<xsl:if test="$tkchinh/Header/caNhan_NhanTKQT_KhongLaBDS= '0'">[ ] Cá nhân nhận thừa kế, quà tặng không phải bất động sản
						</xsl:if>
					</td>
				</tr>
				<tr>
					<td class="align-l">
						<xsl:if test="$tkchinh/Header/TCCN_NhanCNBSX_TrungDauGia= 'true'"> [X] Tổ chức, cá nhân nhận chuyển nhượng biển số xe trúng đấu giá
						</xsl:if>
						<xsl:if test="$tkchinh/Header/TCCN_NhanCNBSX_TrungDauGia= 'false'">[ ] Tổ chức, cá nhân nhận chuyển nhượng biển số xe trúng đấu giá
						</xsl:if>
						<xsl:if test="$tkchinh/Header/TCCN_NhanCNBSX_TrungDauGia= '1'"> [X] Tổ chức, cá nhân nhận chuyển nhượng biển số xe trúng đấu giá
						</xsl:if>
						<xsl:if test="$tkchinh/Header/TCCN_NhanCNBSX_TrungDauGia= '0'">[ ] Tổ chức, cá nhân nhận chuyển nhượng biển số xe trúng đấu giá
						</xsl:if>
					</td>
				</tr>
				<tr>
					<td class="align-l">
						<xsl:if test="$tkchinh/Header/caNhanDuocMienGiamThue= 'true'"> [X] Cá nhân được miễn, giảm thuế theo Hiệp định tránh đánh thuế hai lần (*)
						</xsl:if>
						<xsl:if test="$tkchinh/Header/caNhanDuocMienGiamThue= 'false'">[ ] Cá nhân được miễn, giảm thuế theo Hiệp định tránh đánh thuế hai lần (*)
						</xsl:if>
						<xsl:if test="$tkchinh/Header/caNhanDuocMienGiamThue= '1'"> [X] Cá nhân được miễn, giảm thuế theo Hiệp định tránh đánh thuế hai lần (*)
						</xsl:if>
						<xsl:if test="$tkchinh/Header/caNhanDuocMienGiamThue= '0'">[ ] Cá nhân được miễn, giảm thuế theo Hiệp định tránh đánh thuế hai lần (*)
						</xsl:if>
					</td>
				</tr>
				<tr>
					<td class="align-l">
						<xsl:if test="$tkchinh/Header/CN_CNBSX_TrungDauGia_KhaiCQT= 'true'"> [X] Cá nhân chuyển nhượng biển số xe trúng đấu giá trực tiếp khai thuế với cơ quan thuế
						</xsl:if>
						<xsl:if test="$tkchinh/Header/CN_CNBSX_TrungDauGia_KhaiCQT= 'false'">[ ] Cá nhân chuyển nhượng biển số xe trúng đấu giá trực tiếp khai thuế với cơ quan thuế
						</xsl:if>
						<xsl:if test="$tkchinh/Header/CN_CNBSX_TrungDauGia_KhaiCQT= '1'"> [X] Cá nhân chuyển nhượng biển số xe trúng đấu giá trực tiếp khai thuế với cơ quan thuế
						</xsl:if>
						<xsl:if test="$tkchinh/Header/CN_CNBSX_TrungDauGia_KhaiCQT= '0'">[ ] Cá nhân chuyển nhượng biển số xe trúng đấu giá trực tiếp khai thuế với cơ quan thuế
						</xsl:if>
					</td>
				</tr>

			</table>
			<br/>
			<table class="ttinnnt_table" width="100%">
				<tr>
					<td colspan="3">
						<b>I. THÔNG TIN CÁ NHÂN NHẬN THỪA KẾ, QUÀ TẶNG, BÊN NHẬN CHUYỂN NHƯỢNG BIỂN SỐ XE TRÚNG ĐẤU GIÁ</b>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[04] Tên tổ chức, cá nhân: </b><xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[05] Mã số thuế: </b>
							<xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[06] </b>Số định danh cá nhân/Hộ chiếu: <xsl:value-of select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/Header/ct06_cmt"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[07] </b>Ngày, tháng, năm sinh: <xsl:value-of select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/Header/ct07_ngaySinh"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[08] </b>Quốc tịch: <xsl:value-of select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/Header/ct08_ten_quocTich"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[09] </b> Điện thoại: <xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/>
					</td>
					<td>
						<b>[10]</b> Email: <xsl:value-of select="$ttkthue/NNT/emailNNT"/>
					</td>
				</tr>
				<xsl:if test="$ttkthue/DLyThue">
					<tr>
						<td colspan="3">
							<b>[11] Tên tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế (nếu có): </b>
								<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[12] </b> Mã số thuế:
								<xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
						</td>
					</tr>					
					<tr>
						<td colspan="3">
							<b>[13]</b> Hợp đồng dịch vụ làm thủ tục về thuế:
							Số:
							<xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
							<span style="margin-left:70px;">
								Ngày:
								<xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
							</span>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="not($ttkthue/DLyThue)">
					<tr>
						<td colspan="3">
							<b>[11] Tên tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế (nếu có): </b>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[12] Mã số thuế: </b>
						</td>
					</tr>
					<tr>
						<td colspan="2">
							<b>[13] </b> Hợp đồng dịch vụ làm thủ tục về thuế: Số
                        </td>
						<td> Ngày:
                        </td>
					</tr>
				</xsl:if>
			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter_TT89">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>

	<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về số liệu đã khai./.</span>
	<div class="footer_div">
		<table>
			<tr>
				<td width="25%">
					<br/>
					<b>NGƯỜI TRỰC TIẾP THỰC HIỆN DỊCH VỤ LÀM THỦ TỤC VỀ THUẾ</b>
				</td>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
			<tr>
				
				<td width="20%">
					Họ và tên: <br/> <br/>
					Chứng chỉ nghiệp vụ chuyên môn về thuế số:
				</td>
				<td colspan="1" width="20%">
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
					 <br/> <br/>
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="35%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i> (Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/ <br/>Ký điện tử/ Xác nhận điện tử)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
					<td width="35%" style="text-align:center"/>
				</xsl:if>
			</tr>
			<tr>
				
				<td width="25%"/>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c"/>
			</tr>
			<tr>
				
				<td width="25%"/>
				<td width="35%"/>
				<td colspan="1" width="30%" class="align-c">
				<br/>
				<br/>					
					<xsl:value-of select="$kskthue/TKhaiThue/nguoiKy"/>
				</td>
			</tr>
		</table>
		<br/>
		</div>
	</xsl:template>
 
	<xsl:template match="/">
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'(Thông tư số 89/2026/TT-BTC ngày 30 tháng 06 năm 2026 của Bộ trưởng Bộ Tài chính)'"/>
		<xsl:call-template name="tkhaiHeader_04_TKQT_TNCN_TT89">
			<xsl:with-param name="mauTKhai" select="'04/TKQT-TNCN'"/>
			<xsl:with-param name="moTaBieuMau" select="'Thông tư số 89/2026/TT-BTC ngày 30 tháng 06 năm 2026 của Bộ trưởng Bộ Tài chính'"/>
			<xsl:with-param name="ghuchuTK" select="'(Áp dụng đối với cá nhân nhận thừa kế, quà tặng không phải là bất động sản; Tổ chức, cá nhân nhận chuyển nhượng biển số xe trúng đấu giá; Cá nhân chuyển nhượng biển số xe trúng đấu giá trực tiếp khai thuế với cơ quan thuế)'"/>
		</xsl:call-template>

		<div class="ndungtkhai_div">
			<div class="content">
				<table>
					<tr>
						<td colspan="3">
							<b>II. VĂN BẢN GIAO NHẬN THỪA KẾ, QUÀ TẶNG</b>
						</td>
					</tr>
					<tr>
						<td>
							<b>[14]</b> Làm tại: <xsl:value-of select="$tkchinh/VanBanGiaoNhan/ct14_diaDiem"/>
							<span style="margin-left:70px;">
								ngày: <xsl:value-of select="ihtkk:stringDatetime($tkchinh/VanBanGiaoNhan/ct14_ngay_lam,'dd/mm/yyyy')"/>					
							</span>
							<span style="margin-left:70px;">
								đã được Cơ quan công chứng chứng nhận ngày: <xsl:value-of select="ihtkk:stringDatetime($tkchinh/VanBanGiaoNhan/ct14_ngay_chungNhan,'dd/mm/yyyy')"/>
							</span>					
						</td>
					</tr>
				</table>
				<table>
					<tr>
						<td colspan="3">
							<b>III. THÔNG TIN VỀ CÁ NHÂN CHO THỪA KẾ, QUÀ TẶNG; CÁ NHÂN CHUYỂN NHƯỢNG BIỂN SỐ XE TRÚNG ĐẤU GIÁ</b>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[15] Họ và tên: </b><xsl:value-of select="$tkchinh/ThongTinCaNhan/ct15_hoTen"/>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[16]  </b>Mã số thuế:
								<xsl:value-of select="$tkchinh/ThongTinCaNhan/ct16_mst"/>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[17] </b>Số định danh cá nhân/Hộ chiếu: <xsl:value-of select="$tkchinh/ThongTinCaNhan/ct17_cccd"/>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[18] </b>Quốc tịch: <xsl:value-of select="$tkchinh/ThongTinCaNhan/ct18_ten_quocTich"/>
						</td>
					</tr>
					<tr>
						<td>
							<b>[19] </b> Điện thoại: <xsl:value-of select="$tkchinh/ThongTinCaNhan/ct19_dthoai"/>
						</td>
						<td>
							<b>[20]</b> Email: <xsl:value-of select="$tkchinh/ThongTinCaNhan/ct20_email"/>
						</td>
					</tr>
				</table>
				<table>
					<tr>
						<td colspan="3">
							<b>IV. LOẠI TÀI SẢN</b>
						</td>
					</tr>
					<tr>
						<td>
							<b>[21]</b> Chứng khoán
						</td>
						<td colspan="2">
							<xsl:if test="$tkchinh/LoaiTaiSan/ct21_chungKhoan= 'true'">[X]</xsl:if>
							<xsl:if test="$tkchinh/LoaiTaiSan/ct21_chungKhoan= 'false'">[ ]</xsl:if>
							<xsl:if test="$tkchinh/LoaiTaiSan/ct21_chungKhoan= '1'">[X]</xsl:if>
							<xsl:if test="$tkchinh/LoaiTaiSan/ct21_chungKhoan= '0'">[ ]</xsl:if>
						</td>
					</tr>
					<tr>
						<td>
							<b>[22]</b> Vốn góp
						</td>
						<td colspan="2" class="align-l">
							<xsl:if test="$tkchinh/LoaiTaiSan/ct22_vonGop= 'true'">[X]</xsl:if>
						    <xsl:if test="$tkchinh/LoaiTaiSan/ct22_vonGop= 'false'">[ ]</xsl:if>
							<xsl:if test="$tkchinh/LoaiTaiSan/ct22_vonGop= '1'">[X]</xsl:if>
						    <xsl:if test="$tkchinh/LoaiTaiSan/ct22_vonGop= '0'">[ ]</xsl:if>
						</td>
					</tr>
	
					<tr>
						<td>
							<b>[23]</b> Tài sản phải đăng ký sở hữu hoặc sử dụng
						</td>
						<td colspan="2" class="align-l">
							<xsl:choose>
								<xsl:when test="$tkchinh/LoaiTaiSan/ct23_taiSan='true' or $tkchinh/LoaiTaiSan/ct23_taiSan='1'">
									[X]
								</xsl:when>
								<xsl:otherwise>
									[ ]
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>

					<xsl:if test="($tkchinh/LoaiTaiSan/ct23_taiSan='true' or $tkchinh/LoaiTaiSan/ct23_taiSan='1')           and string-length(normalize-space($tkchinh/LoaiTaiSan/ct23_mgd_LPTB)) &gt; 0">
						<tr>
							<td colspan="2" class="align-l">
								Mã hồ sơ tờ khai LPTB:
								<xsl:value-of select="$tkchinh/LoaiTaiSan/ct23_mgd_LPTB"/>
							</td>
						</tr>
					</xsl:if>
					
					<tr>
						<td>
							<b>[24]</b> Biển số xe trúng đấu giá
						</td>
						<td colspan="2" class="align-l">
							<xsl:choose>
								<xsl:when test="$tkchinh/LoaiTaiSan/ct24_bienXeTrungDG='true' or $tkchinh/LoaiTaiSan/ct24_bienXeTrungDG='1'">
									[X]
								</xsl:when>
								<xsl:otherwise>
									[ ]
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>

					<xsl:if test="($tkchinh/LoaiTaiSan/ct24_bienXeTrungDG='true' or $tkchinh/LoaiTaiSan/ct24_bienXeTrungDG='1')           and string-length(normalize-space($tkchinh/LoaiTaiSan/ct24_mgd_LPTB)) &gt; 0">
						<tr>
							<td colspan="2" class="align-l">
								Mã hồ sơ tờ khai LPTB:
								<xsl:value-of select="$tkchinh/LoaiTaiSan/ct24_mgd_LPTB"/>
							</td>
						</tr>
					</xsl:if>
					
				</table>
				<table>
					<tr>
						<td colspan="3">
							<b>V(a). [25] GIẤY CHỨNG NHẬN QUYỀN SỬ DỤNG HOẶC SỞ HỮU TÀI SẢN SỐ: </b>
									<xsl:value-of select="$tkchinh/GiayChungNhan/ct25_so"/>.
									Do cơ quan: <xsl:value-of select="$tkchinh/GiayChungNhan/ct25_coQuanCap"/>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							Cấp ngày: <xsl:value-of select="ihtkk:stringDatetime($tkchinh/GiayChungNhan/ct25_ngayCap,'dd/mm/yyyy')"/>
						</td>
					</tr>
				</table>
				<table>
					<tr>
						<td colspan="3">
							<b>V(b). THÔNG TIN TỔ CHỨC PHÁT HÀNH CHỨNG KHOÁN HOẶC TỔ CHỨC NƠI CÁ NHÂN CÓ VỐN GÓP </b>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[26] Tên tổ chức: </b><xsl:value-of select="$tkchinh/ToChucPhatHanh/ct26_ten"/>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[27] </b>Mã số thuế:
								<xsl:value-of select="$tkchinh/ToChucPhatHanh/ct27_mst"/>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[28] </b> Địa chỉ: <xsl:value-of select="$tkchinh/ToChucPhatHanh/ct28_dchi"/>
						</td>
					</tr>
					<tr>
						<td>
							<b>[29]</b> Xã/Phường/Đặc khu: <xsl:value-of select="$tkchinh/ToChucPhatHanh/ct29_tenXa"/>
						</td>
						<td colspan="2">
							<b>[30]</b> Tỉnh/Thành phố: <xsl:value-of select="$tkchinh/ToChucPhatHanh/ct30_tenTinh"/>
						</td>
					</tr>
					<tr>
						<td>
							<b>[31] </b> Điện thoại: <xsl:value-of select="$tkchinh/ToChucPhatHanh/ct31_dthoai"/>
						</td>
						<td colspan="2">
							<b>[32]</b> Email: <xsl:value-of select="$tkchinh/ToChucPhatHanh/ct32_email"/>
						</td>
					</tr>
				</table>
				<table>
					<tr>
						<td colspan="3">
							<b>VI. THU NHẬP TỪ NHẬN THỪA KẾ, QUÀ TẶNG HOẶC GIÁ CHUYỂN NHƯỢNG BIỂN SỐ XE TRÚNG ĐẤU GIÁ (bao gồm cả xe gắn với biển số trúng đấu giá)</b>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[33]</b> Số tiền: <xsl:value-of select="ihtkk:formatNumber($tkchinh/ThuNhap/ct33_soTien)"/> đồng</td>
					</tr>
					<tr>
						<td colspan="3">
							<i>(Viết bằng chữ: <xsl:value-of select="$tkchinh/ThuNhap/ct33_vietBangChu"/></i>)</td>
					</tr>
				</table>
				<table>
					<tr>
						<td colspan="3">
							<b>VII. THU NHẬP ĐƯỢC MIỄN GIẢM THEO HIỆP ĐỊNH TRÁNH ĐÁNH THUẾ HAI LẦN</b>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[34]</b> Số tiền <xsl:value-of select="ihtkk:formatNumber($tkchinh/ThuNhapDuocMien/ct34_soTien)"/> đồng</td>
					</tr>
					<tr>
						<td colspan="3">
							<i>(Viết bằng chữ: <xsl:value-of select="$tkchinh/ThuNhapDuocMien/ct34_vietBangChu"/></i>)</td>
					</tr>
				</table>
			</div>
		</div>
		<xsl:call-template name="tkhaiFooter_TT89"/>
			<div><b><u><i>Ghi chú: </i></u></b></div>
			<div><i>- (*) Trường hợp cá nhân được miễn, giảm thuế theo Hiệp định tránh đánh thuế hai lần thì nộp hồ sơ khai thuế của lần khai thuế đầu tiên cùng với Hồ sơ thông báo miễn, giảm thuế theo Hiệp định theo quy định.</i></div>
			<div><i>- Trường hợp cá nhân đồng thời nhận thừa kế, quà tặng của nhiều loại chứng khoán thì không ghi thông tin vào mục V(b).</i></div>
		<table style="page-break-inside: avoid;">
				<tr>
					<td>
						<div id="sigDiv"/>
					</td>
				</tr>
			</table>
	</xsl:template>
</xsl:stylesheet>