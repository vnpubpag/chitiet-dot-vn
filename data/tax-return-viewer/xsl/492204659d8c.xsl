<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
 <xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt/KTThue"/><xsl:param name="kieuKyhddt" select="$ttchunghddt/LKTThue"/><xsl:template name="BieuNguDatNuoc">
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
				<!--<div style="width:80% ">-->
					<xsl:value-of select="$ghuchuTK_"/>
				<!--</div>-->
			</td>
			<td/>
		</tr>
	</xsl:template><xsl:template name="tkhaiHeader_04_TKQT_TNCN">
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
			</table>
			<br/>
			<table class="ttinnnt_table" width="100%">
				<tr>
					<td colspan="3">
						<b>I. THÔNG TIN CÁ NHÂN NHẬN THỪA KẾ, QUÀ TẶNG</b>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[04] Họ và tên: </b><xsl:value-of select="$ttkthue/NNT/tenNNT"/>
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
						<b>[06] </b>Số CMND/CCCD/Hộ chiếu: <xsl:value-of select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/Header/ct06_cmt"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[07] </b>Quốc tịch: <xsl:value-of select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/Header/ct07_ten_quocTich"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[08] </b> Địa chỉ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[09]</b> Quận/Huyện: <xsl:value-of select="$ttkthue/NNT/tenHuyenNNT"/>
					</td>
					<td colspan="2">
						<b>[10]</b> Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[11] </b> Điện thoại: <xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/>
					</td>
					<td>
						<b>[12] </b>Fax: <xsl:value-of select="$ttkthue/NNT/faxNNT"/>
					</td>
					<td>
						<b>[13]</b> E-mail: <xsl:value-of select="$ttkthue/NNT/emailNNT"/>
					</td>
				</tr>
				<xsl:if test="$ttkthue/DLyThue">
					<tr>
						<td colspan="3">
							<b>[14] Tên đại lý thuế (nếu có): </b>
								<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[15] </b> Mã số thuế:
								<xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
						</td>
					</tr>
					<tr>
						<td colspan="2">
							<b>[16] </b> Hợp đồng đại lý thuế: Số  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
						</td>
						<td> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="not($ttkthue/DLyThue)">
					<tr>
						<td colspan="3">
							<b>[14] Tên đại lý thuế (nếu có): </b>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[15] Mã số thuế: </b>
						</td>
					</tr>
					<tr>
						<td colspan="2">
							<b>[16] </b> Hợp đồng đại lý thuế: Số  
                        </td>
						<td> Ngày: 
                        </td>
					</tr>
				</xsl:if>
			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter_TT80">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>

	<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về số liệu đã khai./.</span>
	<div class="footer_div">
		<table>
			<tr>
				<td width="25%">
					<br/>
					<b>NHÂN VIÊN ĐẠI LÝ THUẾ</b>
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
					Chứng chỉ hành nghề số:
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
					<i> (Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/Ký điện tử)</i>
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
		<xsl:variable name="moTaBieuMau" select="'(Ban hành kèm theo Thông tư số 80/2021/TT-BTC ngày 29 tháng 9 năm 2021 của Bộ trưởng Bộ Tài chính)'"/>
		<xsl:call-template name="tkhaiHeader_04_TKQT_TNCN">
			<xsl:with-param name="mauTKhai" select="'04/TKQT-TNCN'"/>
			<xsl:with-param name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 80/2021/TT-BTC ngày 29 tháng 9 năm 2021 của Bộ trưởng Bộ Tài chính'"/>
			<xsl:with-param name="ghuchuTK" select="'(Áp dụng đối với cá nhân nhận thừa kế, quà tặng không phải là bất động sản)'"/>
		</xsl:call-template>

		<div class="ndungtkhai_div">
			<div class="content">
				<table>
					<tr>
						<td colspan="3">
							<b>II. VĂN BẢN GIAO NHẬN THỪA KỀ, QUÀ TẶNG</b>
						</td>
					</tr>
					<tr>
						<td>
							<b>[17]</b> Làm tại <xsl:value-of select="$tkchinh/VanBanGiaoNhan/ct17_diaDiem"/>
								ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/VanBanGiaoNhan/ct17_ngay_lam,'dd/mm/yyyy')"/>
								đã được Cơ quan công chứng chứng nhận ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/VanBanGiaoNhan/ct17_ngay_chungNhan,'dd/mm/yyyy')"/>
						</td>
					</tr>
				</table>
				<table>
					<tr>
						<td colspan="3">
							<b>III. THÔNG TIN VỀ CÁ NHÂN CHO THỪA KẾ, QUÀ TẶNG</b>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[18] Họ và tên: </b><xsl:value-of select="$tkchinh/ThongTinCaNhan/ct18_hoTen"/>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[19]  </b>Mã số thuế:
								<xsl:value-of select="$tkchinh/ThongTinCaNhan/ct19_mst"/>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[20] </b>Số CMND/CCCD/Hộ chiếu: <xsl:value-of select="$tkchinh/ThongTinCaNhan/ct20_cmt"/>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[21] </b>Quốc tịch: <xsl:value-of select="$tkchinh/ThongTinCaNhan/ct21_ten_quocTich"/>
						</td>
					</tr>
					<tr>
						<td>
							<b>[22] </b> Địa chỉ: <xsl:value-of select="$tkchinh/ThongTinCaNhan/ct22_dchi"/>
						</td>
					</tr>
					<tr>
						<td>
							<b>[22a]</b> Quận/Huyện: <xsl:value-of select="$tkchinh/ThongTinCaNhan/ct22_tenQuanHuyen"/>
						</td>
						<td colspan="2">
							<b>[22b]</b> Tỉnh/Thành phố: <xsl:value-of select="$tkchinh/ThongTinCaNhan/ct22_tenTinh"/>
						</td>
					</tr>
					<tr>
						<td>
							<b>[23] </b> Điện thoại: <xsl:value-of select="$tkchinh/ThongTinCaNhan/ct23_dthoai"/>
						</td>
						<td>
							<b>[24] </b>Fax: <xsl:value-of select="$tkchinh/ThongTinCaNhan/ct24_fax"/>
						</td>
						<td>
							<b>[25]</b> E-mail: <xsl:value-of select="$tkchinh/ThongTinCaNhan/ct25_email"/>
						</td>
					</tr>
				</table>
				<table>
					<tr>
						<td colspan="3">
							<b>IV. LOẠI TÀI SẢN ĐƯỢC NHẬN THỪA KẾ, QUÀ TẶNG</b>
						</td>
					</tr>
					<tr>
						<td>
							<b>[26]</b> Chứng khoán
						</td>
						<td colspan="2">
							<xsl:if test="$tkchinh/LoaiTaiSan/ct26_chungKhoan= 'true'">[X]</xsl:if>
							<xsl:if test="$tkchinh/LoaiTaiSan/ct26_chungKhoan= 'false'">[ ]</xsl:if>
							<xsl:if test="$tkchinh/LoaiTaiSan/ct26_chungKhoan= '1'">[X]</xsl:if>
							<xsl:if test="$tkchinh/LoaiTaiSan/ct26_chungKhoan= '0'">[ ]</xsl:if>
						</td>
					</tr>
					<tr>
						<td>
							<b>[27]</b> Vốn góp
						</td>
						<td colspan="2" class="align-l">
							<xsl:if test="$tkchinh/LoaiTaiSan/ct27_vonGop= 'true'">[X]</xsl:if>
						    <xsl:if test="$tkchinh/LoaiTaiSan/ct27_vonGop= 'false'">[ ]</xsl:if>
							<xsl:if test="$tkchinh/LoaiTaiSan/ct27_vonGop= '1'">[X]</xsl:if>
						    <xsl:if test="$tkchinh/LoaiTaiSan/ct27_vonGop= '0'">[ ]</xsl:if>
						</td>
					</tr>
					<tr>
						<td>
							<b>[28]</b> Tài sản phải đăng ký sở hữu hoặc sử dụng
						</td>
						<td colspan="2" class="align-l">
							<xsl:if test="$tkchinh/LoaiTaiSan/ct28_taiSan= 'true'">[X]</xsl:if>
							<xsl:if test="$tkchinh/LoaiTaiSan/ct28_taiSan= 'false'">[ ]</xsl:if>
							<xsl:if test="$tkchinh/LoaiTaiSan/ct28_taiSan= '1'">[X]</xsl:if>
							<xsl:if test="$tkchinh/LoaiTaiSan/ct28_taiSan= '0'">[ ]</xsl:if>
						</td>
					</tr>
				</table>
				<table>
					<tr>
						<td colspan="3">
							<b>V(a). GIẤY CHỨNG NHẬN QUYỀN SỬ DỤNG HOẶC SỞ HỮU TÀI SẢN THỪA KẾ, QUÀ TẶNG</b>
						</td>
					</tr>
					<tr>
						<td>
							<b>[29] </b>Số:  <xsl:value-of select="$tkchinh/GiayChungNhan/ct29_so"/>. 
									Do cơ quan <xsl:value-of select="$tkchinh/GiayChungNhan/ct29_coQuanCap"/> Cấp ngày 
									 <xsl:value-of select="ihtkk:stringDatetime($tkchinh/GiayChungNhan/ct29_ngayCap,'dd/mm/yyyy')"/>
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
							<b>[30] Tên tổ chức: </b><xsl:value-of select="$tkchinh/ToChucPhatHanh/ct30_ten"/>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[31] </b>Mã số thuế: 
								<xsl:value-of select="$tkchinh/ToChucPhatHanh/ct31_mst"/>
						</td>
					</tr>
					<tr>
						<td>
							<b>[32] </b> Địa chỉ: <xsl:value-of select="$tkchinh/ToChucPhatHanh/ct32_dchi"/>
						</td>
					</tr>
					<tr>
						<td>
							<b>[33]</b> Quận/Huyện: <xsl:value-of select="$tkchinh/ToChucPhatHanh/ct33_tenQuanHuyen"/>
						</td>
						<td colspan="2">
							<b>[34]</b> Tỉnh/Thành phố: <xsl:value-of select="$tkchinh/ToChucPhatHanh/ct34_tenTinh"/>
						</td>
					</tr>
					<tr>
						<td>
							<b>[35] </b> Điện thoại: <xsl:value-of select="$tkchinh/ToChucPhatHanh/ct35_dthoai"/>
						</td>
						<td>
							<b>[36] </b>Fax: <xsl:value-of select="$tkchinh/ToChucPhatHanh/ct36_fax"/>
						</td>
						<td>
							<b>[37]</b> E-mail: <xsl:value-of select="$tkchinh/ToChucPhatHanh/ct37_email"/>
						</td>
					</tr>
				</table>
				<table>
					<tr>
						<td colspan="3">
							<b>VI. THU NHẬP TỪ NHẬN THỪA KẾ, QUÀ TẶNG</b>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[38]</b> Số tiền: <xsl:value-of select="ihtkk:formatNumber($tkchinh/ThuNhap/ct38_soTien)"/> đồng.</td>
					</tr>
					<tr>
						<td colspan="3">
							<i>(Viết bằng chữ): <xsl:value-of select="$tkchinh/ThuNhap/ct38_vietBangChu"/></i>.</td>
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
							<b>[39]</b> Số tiền <xsl:value-of select="ihtkk:formatNumber($tkchinh/ThuNhapDuocMien/ct39_soTien)"/> đồng.</td>
					</tr>
					<tr>
						<td colspan="3">
							<i>(Viết bằng chữ): <xsl:value-of select="$tkchinh/ThuNhapDuocMien/ct39_vietBangChu"/></i>.</td>
					</tr>
				</table>
			</div>	
		</div>
		<xsl:call-template name="tkhaiFooter_TT80"/>
			<div><b><u><i>Ghi chú: </i></u></b></div>
			<div><i>- (*) Trường hợp cá nhân được miễn, giảm thuế theo Hiệp định tránh đánh thuế hai lần thì nộp hồ sơ khai thuế của lần khai thuế đầu tiên cùng với Hồ sơ thông báo miễn, giảm thuế theo Hiệp định theo quy định.</i></div>
			<div><i>- Cá nhân nhận thừa kế, quà tặng là chứng khoán, phần vốn góp nộp hồ sơ khai thuế tại cơ quan thuế quản lý doanh nghiệp phát hành chứng khoán, doanh nghiệp có phần vốn góp. Cá nhân đồng thời nhận thừa kế, quà tặng của nhiều loại chứng khoán, phần vốn góp nộp hồ sơ khai thuế tại Chi cục Thuế nơi cá nhân cư trú.</i></div>
		<table style="page-break-inside: avoid;">
				<tr>
					<td>
						<div id="sigDiv"/>
					</td>
				</tr>
			</table>
	</xsl:template>		
</xsl:stylesheet>