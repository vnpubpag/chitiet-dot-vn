<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader_01_CNKD_283">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table class="ttinnnt_table">
				<tr>
					<td style="width:80%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
						<br/>-------------------------
            </td>
					<td style="width:17% ; vertical-align: top;" rowSpan="5" align="top">
						<div class="bieu_mau_div">
							<div>Mẫu số: <b>
									<xsl:value-of select="$mauTKhai"/>
								</b>
								<br/>
								<span class="mtatentkhai" style="font-size:9pt">(
                            <xsl:value-of select="$moTaBieuMau"/>
                            ) </span>
							</div>
						</div>
					</td>
				</tr>
				<tr>
					<td class="tentkhai">
						<xsl:value-of select="translate($ttkthue/TKhaiThue/tenTKhai,$smallcase,$uppercase)"/>
					</td>
				</tr>
				<tr>
					<td class="mtatentkhai">
						<div style="width:80% ">
							<xsl:value-of select="$ghuchuTK"/>
						</div>
					</td>
				</tr>
				<tr>
					<td class="align-l">
						[<xsl:if test="$tkchinh/Header/hkdcnkdnopthuekhoan='true' or $tkchinh/Header/hkdcnkdnopthuekhoan='1' ">x</xsl:if>]: HKD, CNKD nộp thuế theo phương pháp khoán<br/>
						[<xsl:if test="$tkchinh/Header/cnkdnopps='true' or $tkchinh/Header/cnkdnopps='1'">x</xsl:if>]: CNKD nộp thuế theo từng lần phát sinh<br/>
						[<xsl:if test="$tkchinh/Header/tccnkhainopthay='true' or $tkchinh/Header/tccnkhainopthay='1'">x</xsl:if>]: Tổ chức, cá nhân khai thuế thay, nộp thuế thay<br/>
						[<xsl:if test="$tkchinh/Header/hkdcnkdnopkekhai='true' or $tkchinh/Header/hkdcnkdnopkekhai='1'">x</xsl:if>]: HKD, CNKD nộp thuế theo phương pháp kê khai<br/>
						[<xsl:if test="$tkchinh/Header/hkdcnkdnnxddoanhthu='true' or $tkchinh/Header/hkdcnkdnnxddoanhthu='1'">x</xsl:if>]: HKD, CNKD trong lĩnh vực ngành nghề có căn cứ xác định được doanh thu theo xác nhận của cơ quan chức năng<br/>
						[<xsl:if test="$tkchinh/Header/hkdchuyendoipptinhthue='true' or $tkchinh/Header/hkdchuyendoipptinhthue='1'">x</xsl:if>]: Hộ khoán chuyển đổi phương pháp tính thuế<br/>
					</td>
				</tr>
				<tr>
					<td class="align-c">
						<xsl:if test="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy='Y'">
							<b>[01]</b> Kỳ tính thuế: <b>[01a] </b> <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/> (từ tháng <xsl:value-of select="ihtkk:stringDatetime(HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,'dd/mm/yyyy')"/>  đến tháng <xsl:value-of select="ihtkk:stringDatetime(HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay,'dd/mm/yyyy')"/>)   
                        </xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy='M'">
							<b>[01]</b> Kỳ tính thuế: <b>[01b] </b> <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>    
                        </xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy='Q'">
							<b>[01]</b> Kỳ tính thuế: <b>[01c] </b> <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>   (từ tháng <xsl:value-of select="ihtkk:stringDatetime(HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,'dd/mm/yyyy')"/>  đến tháng <xsl:value-of select="ihtkk:stringDatetime(HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay,'dd/mm/yyyy')"/>)
                        </xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy='D'">
							<b>[01]</b> Kỳ tính thuế: <b>[01d] </b> Lần phát sinh:  <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>    
                        </xsl:if>
					</td>
				</tr>
				<tr>
					<td class="align-c">
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">
							<b>[02]</b> Lần đầu: [X] <b>[03] </b>Bổ sung lần thứ: [ ]    
                        </xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">
							<b>[02]</b> Lần đầu: [ ] <b>[03] </b>Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                        </xsl:if>
					</td>
				</tr>
			</table>
			<br/>
			<!--<table class="ttinnnt_table">-->
			<table class="ttinnnt_table" width="100%" border="0" cellpadding="0" cellspacing="0" style="width:1100px;">
				<tr>
					<td colspan="3">
					<!--<td colspan="1"> bỏ colspan để hệ thống tự căn chỉnh-->
						<b>[04] Tên người nộp thuế</b>: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
					<!--<td colspan="1"> bỏ colspan để hệ thống tự căn chỉnh-->
						<b>[05] Tên cửa hàng/thương hiệu</b>: <xsl:value-of select="$tkchinh/Header/ct05"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
					<!--<td colspan="1"> bỏ colspan để hệ thống tự căn chỉnh-->
						<b>[06] Tài khoản ngân hàng</b>: <xsl:value-of select="$tkchinh/Header/ct06"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[07] Mã số thuế: </b>
						<xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
				<tr>
					<td colspan="2"><b>[08]</b> Ngành nghề kinh doanh:</td>
					<td><b>[08a]</b> Thay đổi thông tin: [<xsl:if test="$tkchinh/Header/ct08a='true'">x</xsl:if>]</td>
				</tr>
			
						<xsl:for-each select="$tkchinh/Header/CT08/NNgheKDoanh">
												<!--<xsl:variable name="currentRows" select='position()' />áp dụng cho bảng tự đánh số thứ tự-->
										<tr>
										  <!--<td><xsl:value-of select="$currentRows" /></td>áp dụng cho bảng tự đánh số thứ tự-->
										  <td><xsl:value-of select="tenNNgheKDoanh"/></td>
										</tr>
						</xsl:for-each>
				<tr>
				<tr>
					<td colspan="2"><b>[09]</b> Diện tích kinh doanh: <xsl:value-of select="$tkchinh/Header/ct09"/></td>
					<td><b>[09a]</b> Đi thuê: [<xsl:if test="$tkchinh/Header/ct09a='true'">x</xsl:if>]</td>
				</tr>
				<tr>
					<td colspan="3"><b>[10]</b> Số lượng lao động sử dụng thường xuyên: <xsl:value-of select="$tkchinh/Header/ct10"/></td>
				</tr>
				<tr>
					<td colspan="3"><b>[11]</b> Thời gian hoạt động trong ngày từ <xsl:value-of select="$tkchinh/Header/CT11/tuGio"/>:<xsl:value-of select="$tkchinh/Header/CT11/tuPhut"/> giờ đến <xsl:value-of select="$tkchinh/Header/CT11/denGio"/>:<xsl:value-of select="$tkchinh/Header/CT11/denPhut"/></td>
				</tr>
				<tr>
					<td colspan="2"><b>[12] </b> Địa chỉ kinh doanh: </td>
					<td><b>[12a]</b> Thay đổi thông tin: [<xsl:if test="$tkchinh/Header/CT12/ct12a_tdtt='true'">x</xsl:if>]</td>
				</tr>
				<tr>
					<td colspan="3"><b>[12b]</b> Số nhà, đường phố/xóm/ấp/thôn: <xsl:value-of select="$tkchinh/Header/CT12/ct12b_soNha"/></td>
				</tr>
				<tr>
					<td colspan="3"><b>[12c]</b> Xã/phường/đặc khu: <xsl:value-of select="$tkchinh/Header/CT12/ct12c_tenPhuong"/></td>
				</tr>
				<tr>
					<td colspan="3"><b>[12d]</b> Quận/Huyện/Thị xã/ Thành phố thuộc tỉnh: <xsl:value-of select="$tkchinh/Header/CT12/ct12d_tenQuan"/></td>
				</tr>
				<tr>
					<td colspan="3"><b>[12đ]</b> Tỉnh/Thành phố: <xsl:value-of select="$tkchinh/Header/CT12/ct12d_tenTinh"/> </td>
				</tr>
				<tr>
					<td colspan="3"><b>[12e]</b> Kinh doanh tại chợ biên giới: [<xsl:if test="$tkchinh/Header/CT12/ct12e_kdbiengioi='true'">x</xsl:if>] </td>
				</tr>
				<tr>
					<td colspan="3"><b>[13] </b> Địa chỉ cư trú: </td>
				</tr>
				<tr>
					<td colspan="3"><b>[13a]</b> Số nhà, đường phố/xóm/ấp/thôn: <xsl:value-of select="$tkchinh/Header/CT13/ct13a_soNha"/></td>
				</tr>
				<tr>
					<td colspan="3"><b>[13b]</b> Xã/Phường/Đặc khu: <xsl:value-of select="$tkchinh/Header/CT13/ct13b_tenPhuong"/></td>
				</tr>
				<tr>
					<td colspan="3"><b>[13c]</b> Quận/Huyện/Thị xã/ Thành phố thuộc tỉnh: <xsl:value-of select="$tkchinh/Header/CT13/ct13c_tenQuan"/></td>
				</tr>
				<tr>
					<td colspan="3"><b>[13d]</b> Tỉnh/Thành phố: <xsl:value-of select="$tkchinh/Header/CT13/ct13d_tenTinh"/> </td>
				</tr>
				<tr>
					<td>
						<b>[14] </b> Điện thoại: <xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/>
					</td>
					<td>
						<b>[15] </b>Fax: <xsl:value-of select="$ttkthue/NNT/faxNNT"/>
					</td>
					<td>
						<b>[16]</b> E-mail: <xsl:value-of select="$ttkthue/NNT/emailNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
					<b>[17]</b> Văn bản uỷ quyền (nếu có): <xsl:value-of select="$tkchinh/Header/ct17"/> ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/ct17_ngay,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/ct17_ngay,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/ct17_ngay,'yyyy')"/>
					</td>
				</tr>
					<td colspan="3"><b>[18]</b> Trường hợp cá nhân kinh doanh chưa đăng ký thuế thì khai thêm các thông tin sau:</td>
				</tr>
				<tr>
					<td colspan="3"><b>[18a]</b> Ngày sinh: <xsl:value-of select="$tkchinh/Header/CNKDChuaDangKyThue/ct18a_ngaySinh"/></td>
				</tr>
				<tr>
					<td colspan="3"><b>[18b]</b> Quốc tịch: <xsl:value-of select="$tkchinh/Header/CNKDChuaDangKyThue/ct18b_tenQuocTich"/></td>
				</tr>
				<tr>			
					<td colspan="3"><b>[18c]</b> Số CMND/CCCD: <xsl:value-of select="$tkchinh/Header/CNKDChuaDangKyThue/ct18c_soCMND_CCCD"/></td>
				</tr>
				<tr>			
					<td colspan="3"><b>[18c.1]</b> Ngày cấp: <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/CNKDChuaDangKyThue/ct18c_1_ngayCap,'dd/mm/yyyy')"/></td>
				</tr>
				<tr>			
					<td colspan="3"><b>[18c.2]</b> Nơi cấp: <xsl:value-of select="$tkchinh/Header/CNKDChuaDangKyThue/ct18c_2_noiCap_ten"/></td>
				</tr> 
				<tr>
					<td colspan="3"> Trường hợp cá nhân kinh doanh thuộc đối tượng không có CMND/CCCD tại Việt Nam thì kê khai thông tin tại một trong các thông tin sau: </td>
				</tr>
				<tr>			
					<td colspan="3"><b>[18d]</b> Số hộ chiếu: <xsl:value-of select="$tkchinh/Header/CNKDKhongCoCMND_CCCD/ct18d_soHoChieu"/></td>
				</tr>
				<tr>			
					<td colspan="3"><b>[18d.1]</b> Ngày cấp: <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/CNKDKhongCoCMND_CCCD/ct18d_1_ngayCap,'dd/mm/yyyy')"/></td>
				</tr>
				<tr>			
					<td colspan="3"><b>[18d.2]</b> Nơi cấp: <xsl:value-of select="$tkchinh/Header/CNKDKhongCoCMND_CCCD/ct18d_2_noiCap_ten"/></td>
				</tr>   
				<tr>			
					<td colspan="3"><b>[18đ]</b> Số giấy thông hành (đối với thương nhân nước ngoài): <xsl:value-of select="$tkchinh/Header/CNKDKhongCoCMND_CCCD/ct18dd_soGiayThongHanh"/></td>
				</tr>
				<tr>			
					<td colspan="3"><b>[18đ.1]</b> Ngày cấp: <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/CNKDKhongCoCMND_CCCD/ct18dd_1_ngayCap,'dd/mm/yyyy')"/></td>
				</tr>
				<tr>			
					<td colspan="3"><b>[18đ.2]</b> Nơi cấp: <xsl:value-of select="$tkchinh/Header/CNKDKhongCoCMND_CCCD/ct18dd_2_noiCap_ten"/></td>
				</tr>
				<tr>			
					<td colspan="3"><b>[18e]</b> Số CMND biên giới (đối với thương nhân nước ngoài): <xsl:value-of select="$tkchinh/Header/CNKDKhongCoCMND_CCCD/ct18e_soCMNDBienGioi"/></td>
				</tr>
				<tr>			
					<td colspan="3"><b>[18e.1]</b> Ngày cấp: <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/CNKDKhongCoCMND_CCCD/ct18e_1_ngayCap,'dd/mm/yyyy')"/></td>
				</tr>
				<tr>			
					<td colspan="3"><b>[18e.2]</b> Nơi cấp: <xsl:value-of select="$tkchinh/Header/CNKDKhongCoCMND_CCCD/ct18e_2_noiCap_ten"/></td>
				</tr>	
				<tr>			
					<td colspan="3"><b>[18f]</b> Số Giấy tờ chứng thực cá nhân khác: <xsl:value-of select="$tkchinh/Header/CNKDKhongCoCMND_CCCD/ct18f_soGiayToKhac"/></td>
				</tr>
				<tr>			
					<td colspan="3"><b>[18f.1]</b> Ngày cấp: <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/CNKDKhongCoCMND_CCCD/ct18f_1_ngayCap,'dd/mm/yyyy')"/></td>
				</tr>
				<tr>			
					<td colspan="3"><b>[18f.2]</b> Nơi cấp: <xsl:value-of select="$tkchinh/Header/CNKDKhongCoCMND_CCCD/ct18f_2_noiCap_ten"/></td>
				</tr>	
				<tr>
					<td colspan="3"><b>[18g]</b> Nơi đăng ký thường trú:</td>
				</tr>
				<tr>
					<td colspan="3"><b>[18g.1]</b> Số nhà, đường phố/xóm/ấp/thôn: <xsl:value-of select="$tkchinh/Header/CT18g/ct18g_soNha"/></td>
				</tr>
				<tr>
					<td colspan="3"><b>[18g.2]</b> Xã/Phường/Đặc khu: <xsl:value-of select="$tkchinh/Header/CT18g/ct18g_tenPhuong"/></td>
				</tr>
				<tr>
					<td colspan="3"><b>[18g.3]</b> Quận/Huyện/Thị xã/Thành phố thuộc tỉnh: <xsl:value-of select="$tkchinh/Header/CT18g/ct18g_tenQuan"/></td>
				</tr>
				<tr>
					<td colspan="3"><b>[18g.4]</b> Tỉnh/Thành phố: <xsl:value-of select="$tkchinh/Header/CT18g/ct18g_tenTinh"/></td>
				</tr>
				<tr>
					<td colspan="3"><b>[18h]</b> Chỗ ở hiện tại:</td>
				</tr>
				<tr>
					<td colspan="3"><b>[18h.1]</b> Số nhà, đường phố/xóm/ấp/thôn: <xsl:value-of select="$tkchinh/Header/CT18h/ct18h_soNha"/></td>
				</tr>
				<tr>
					<td colspan="3"><b>[18h.2]</b> Xã/Phường/Đặc khu: <xsl:value-of select="$tkchinh/Header/CT18h/ct18h_tenPhuong"/></td>
				</tr>
				<tr>
					<td colspan="3"><b>[18h.3]</b> Quận/Huyện/Thị xã/Thành phố thuộc tỉnh: <xsl:value-of select="$tkchinh/Header/CT18h/ct18h_tenQuan"/></td>
				</tr>
				<tr>
					<td colspan="3"><b>[18h.4]</b> Tỉnh/Thành phố: <xsl:value-of select="$tkchinh/Header/CT18h/ct18h_tenTinh"/></td>
				</tr>
				<tr>
					<td colspan="3"><b>[18i]</b> Giấy chứng nhận đăng ký hộ kinh doanh (nếu có): Số: <xsl:value-of select="$tkchinh/Header/CT18i/ct18i_soGiayTo"/> </td>
				</tr>   
				<tr>
					<td colspan="3"><b>[18i.1]</b> Ngày cấp: <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/CT18i/ct18i_ngayCap,'dd/mm/yyyy')"/></td>
				</tr>   
				<tr>
					<td colspan="3"><b>[18i.2]</b> Nơi cấp: <xsl:value-of select="$tkchinh/Header/CT18i/ct18i_coQuanCap"/></td>
				</tr>
				<tr>
					<td colspan="3"><b>[18k]</b> Vốn kinh doanh (đồng): <xsl:value-of select="$tkchinh/Header/ct18k"/></td>
				</tr>
				<xsl:if test="not($ttkthue/DLyThue)">
					<tr>
						<td colspan="3">
							<br/>
							<b>[19] Tên đại lý thuế (nếu có): </b>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[20] Mã số thuế: </b>
						</td>
					</tr>
					<tr>
						<td colspan="2">
							<b>[21] </b> Hợp đồng đại lý thuế: Số  
                        </td>
						<td>
					   Ngày: 
                        </td>
					</tr>
				</xsl:if>
				<xsl:if test="$ttkthue/DLyThue">
					<tr>
						<td colspan="3">
							<br/>
							<b>[19] Tên đại lý thuế (nếu có): </b>
							<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[20] Mã số thuế: </b>
							<xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
						</td>
					</tr>
					<tr>
						<td colspan="2">
							<b>[21] </b> Hợp đồng đại lý thuế: Số  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
						</td>
						<td> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
						</td>
					</tr>
				</xsl:if>
				<tr>
					<td colspan="3"><b>[22] Tên của tổ chức khai thay (nếu có): </b><xsl:value-of select="$tkchinh/Header/ToChucKThay/ct22"/></td>
				</tr>
				<tr>
					<td colspan="3"><b>[23]</b> Mã số thuế: <xsl:value-of select="$tkchinh/Header/ToChucKThay/ct23"/></td>
				</tr>
				<tr>
					<td colspan="3"><b>[24]</b> Địa chỉ: <xsl:value-of select="$tkchinh/Header/ToChucKThay/ct24"/></td>
				</tr>
				<tr>
					<td><b>[25]</b> Điện thoại: <xsl:value-of select="$tkchinh/Header/ToChucKThay/ct25"/></td>
					<td><b>[26]</b> Fax: <xsl:value-of select="$tkchinh/Header/ToChucKThay/ct26"/></td>
					<td><b>[27]</b> Email: <xsl:value-of select="$tkchinh/Header/ToChucKThay/ct27"/></td>
				</tr>
			</table>
		</div>		
	</xsl:template>
 <xsl:template name="tkhaiFooter">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>

	<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về những số liệu đã khai./... </span>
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
				
				<td width="25%">
					Họ và tên: <br/> <br/>
					Chứng chỉ hành nghề số:
				</td>
				<td colspan="1" width="30%">
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
					 <br/> <br/>
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="35%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i> Ký, ghi rõ họ tên, chức vụ và đóng dấu (nếu có)</i>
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
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 40/2021/TT-BTC ngày 01/6/2021 của Bộ trưởng Bộ Tài Chính'"/>
		 <xsl:call-template name="tkhaiHeader_01_CNKD_283">
		<xsl:with-param name="mauTKhai" select="'01/CNKD'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<!--<xsl:with-param name="ghuchuTK"   select="'(Áp dụng cho cá nhân kinh doanh nộp thuế theo phương pháp khoán và cá nhân kinh doanh nộp thuế theo từng lần phát sinh )'"/>-->
	  </xsl:call-template>

		<div class="ndungtkhai_div">
            <div class="content">
            
                      	<div> <b>A. KÊ KHAI THUẾ GIÁ TRỊ GIA TĂNG (GTGT), THUẾ THU NHẬP CÁ NHÂN (TNCN)</b> </div>	
							<br/>
							<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
                      <table class="tkhai_table">
                        <tr>
							<td class="align-c" rowspan="2"><b>STT</b></td>
							<td class="align-c " rowspan="2"><b>Nhóm ngành nghề</b></td>
							<td class="align-c" rowspan="2"><b>Mã chỉ tiêu</b></td>
							<td class="align-c" colspan="2"><b>Thuế GTGT</b></td>
							<td class="align-c" colspan="2"><b>Thuế TNCN</b></td>
						</tr>
						<tr>
								<td class="align-c">Doanh thu <br/> (a) </td>
								<td class="align-c">Số thuế <br/>(b)</td>
								<td class="align-c">Doanh thu <br/>(c) </td>
								<td class="align-c">Số thuế  <br/>(d)</td>
						</tr>
						<tr>
							<td class="align-c">(1)</td>
							<td>Phân phối, cung cấp hàng hóa </td>
							<td class="align-c"><b>[28]</b></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/DoanhThuThueGTGT/ct28)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/SoThueGTGT/ct28)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/DoanhThuThueTNCN/ct28)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/SoThueTNCN/ct28)"/></td>
						</tr>
						<tr>
							<td class="align-c">(2)</td>
							<td>Dịch vụ, xây dựng không bao thầu  nguyên vật liệu</td>
							<td class="align-c"><b>[29]</b></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/DoanhThuThueGTGT/ct29)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/SoThueGTGT/ct29)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/DoanhThuThueTNCN/ct29)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/SoThueTNCN/ct29)"/></td>
						</tr>
						<tr>
							<td class="align-c">(3)</td>
							<td>Sản xuất, vận tải, dịch vụ có gắn với hàng hóa, xây dựng có bao thầu nguyên vật liệu</td>
							<td class="align-c"><b>[30]</b></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/DoanhThuThueGTGT/ct30)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/SoThueGTGT/ct30)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/DoanhThuThueTNCN/ct30)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/SoThueTNCN/ct30)"/></td>
						</tr>
						<tr>
							<td class="align-c">(4)</td>
							<td>Hoạt động kinh doanh khác</td>
							<td class="align-c"><b>[31]</b></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/DoanhThuThueGTGT/ct31)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/SoThueGTGT/ct31)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/DoanhThuThueTNCN/ct31)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/SoThueTNCN/ct31)"/></td>
						</tr>
						<tr>
							<td class="align-c"/>
							<td class="align-c"><b>Tổng cộng:</b></td>
							<td class="align-c"><b>[32]</b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/DoanhThuThueGTGT/ct32)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/SoThueGTGT/ct32)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/DoanhThuThueTNCN/ct32)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/SoThueTNCN/ct32)"/></b></td>
						</tr>
					</table>
					<br/>
				<!--<div> <b>Xác định nghĩa vụ thuế TNCN phải nộp:</b> </div>	<br/>
							<div  class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>	
					<table class="tkhai_table">
						<tr>
							<td class="align-c"><b>STT</b></td>
							<td class="align-c"><b>Chỉ tiêu</b></td>
							<td class="align-c"><b>Mã Chỉ tiêu</b></td>
							<td class="align-c"><b>Số tiền</b></td>
						</tr>
						<tr>
							<td class="align-c">1</td>
							<td>Doanh thu tính thuế TNCN do kinh doanh trong khu kinh tế</td>
							<td class="align-c"><b>[35]</b></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/XDinhNVuThue/ct35)"/></td>
						</tr>
						<tr>
							<td class="align-c">2</td>
							<td>Số thuế TNCN được giảm trong khu kinh tế</td>
							<td class="align-c"><b>[36]</b></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/XDinhNVuThue/ct36)"/></td> 
						</tr>
						<tr>
							<td class="align-c">3</td>
							<td>Số thuế TNCN phải nộp [37]=[34d]-[36]</td>
							<td class="align-c"><b>[37]</b></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/XDinhNVuThue/ct37)"/></td>
						</tr>
					</table>
					<br/>-->
					
				<div> <b>B. KÊ KHAI THUẾ TIÊU THỤ ĐẶC BIỆT (TTĐB)</b> </div>
					<br/>
					<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
					<table class="tkhai_table">
						<tr>
							<td class="align-c"><b>STT</b></td>
							<td class="align-c"><b>Hàng hoá, dịch vụ chịu thuế TTĐB</b></td>
							<td class="align-c"><b>Mã chỉ tiêu</b></td>
							<td class="align-c"><b>Đơn vị tính</b></td>
							<td class="align-c"><b>Doanh thu  tính thuế TTĐB</b></td>
							<td class="align-c"><b>Thuế suất</b></td>
							<td class="align-c"><b>Số thuế</b></td>
						</tr>
						<tr>
							<td class="align-c">(1)</td>
							<td class="align-c">(2)</td>
							<td class="align-c">(3)</td>
							<td class="align-c">(4)</td>
							<td class="align-c">(5)</td>
							<td class="align-c">(6)</td>
							<td class="align-c">(7)</td>
						</tr>
						<xsl:for-each select="$tkchinh/KKhaiThueTTDB/CTietKKhaiThueTTDB">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l"><xsl:value-of select="ct2_ten"/></td>
								<td class="align-c"><xsl:value-of select="ct3"/></td>
								<td class="align-c"><xsl:value-of select="ct4"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct5)"/></td>
								<td class="align-r"><xsl:value-of select="ct6"/></td>
	         					<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct7)"/></td>
	         				</tr>	
	         		</xsl:for-each>	
	         		<tr>
						<td/>
						<td class="align-c"><b>Tổng cộng:</b></td>
						<td class="align-c"><b>[33]</b></td>
						<td/>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiThueTTDB/tong_ct5)"/></b></td>
						<td/>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiThueTTDB/tong_ct7)"/></b></td>
					</tr>
					</table>	<br/>	
							
				<div> <b>C. KÊ KHAI THUẾ/PHÍ BẢO VỆ MÔI TRƯỜNG HOẶC THUẾ TÀI NGUYÊN  </b> </div>	<br/>
					<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
						<table class="tkhai_table">
							<tr>
								<td class="align-c"><b>STT</b></td>
								<td class="align-c"><b>Tài nguyên, hàng hóa, sản phẩm</b></td>
								<td class="align-c"><b>Mã chỉ tiêu</b></td>
								<td class="align-c"><b>Đơn vị tính</b></td>
								<td class="align-c"><b>Sản lượng/ Số lượng</b></td>
								<td class="align-c"><b>Giá tính thuế tài nguyên/ mức thuế hoặc phí BVMT</b></td>
								<td class="align-c"><b>Thuế suất</b></td>
								<td class="align-c"><b>Số thuế</b></td>
							</tr>
							<tr>
								<td class="align-c">(1)</td>
								<td class="align-c">(2)</td>
								<td class="align-c">(3)</td>
								<td class="align-c">(4)</td>
								<td class="align-c">(5)</td>
								<td class="align-c">(6)</td>
								<td class="align-c">(7)</td>
								<td class="align-c">(8)</td>
							</tr>
							<tr>
								<td class="align-c"><b>1</b></td>
								<td colspan="7"><b>Khai thuế tài nguyên</b></td>
							</tr>
						<xsl:for-each select="$tkchinh/KKhaiTBVMT_TN/ThueTaiNguyen/CTietThueTaiNguyen">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l"><xsl:value-of select="ct2_ten"/></td>
								<td class="align-c"><xsl:value-of select="ct3"/></td>
								<td class="align-c"><xsl:value-of select="ct4"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct5)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct6)"/></td>
	         					<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct7)"/></td>
	         					<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct8)"/></td>
	         				</tr>	
	         		</xsl:for-each>	
	         		<tr>
						<td class="align-c" colspan="2"><b>Tổng cộng</b></td>
						<td class="align-c"><b>[34]</b></td>
						<td/>
						<td/>
						<td/>
						<td/>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiTBVMT_TN/ThueTaiNguyen/tongCong)"/></b></td>
					</tr>
					<tr>
						<td class="align-c"><b>2</b></td>
						<td colspan="7"><b>Khai thuế bảo vệ môi trường</b></td>
					</tr>
						<xsl:for-each select="$tkchinh/KKhaiTBVMT_TN/ThueBVMT/CTietThueBVMT">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l"><xsl:value-of select="ct2_ten"/></td>
								<td class="align-c"><xsl:value-of select="ct3"/></td>
								<td class="align-c"><xsl:value-of select="ct4"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct5)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct6)"/></td>
	         					<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct7)"/></td>
	         					<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct8)"/></td>
	         				</tr>	
	         		</xsl:for-each>	
	         		<tr>
						<td class="align-c" colspan="2"><b>Tổng cộng</b></td>
						<td class="align-c"><b>[35]</b></td>
						<td/>
						<td/>
						<td/>
						<td/>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiTBVMT_TN/ThueBVMT/tongCong)"/></b></td>
					</tr>
					<tr>
						<td class="align-c"><b>3</b></td>
						<td colspan="7"><b>Khai phí bảo vệ môi trường</b></td>
					</tr>
						<xsl:for-each select="$tkchinh/KKhaiTBVMT_TN/PhiBVMT/CTietPhiBVMT">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l"><xsl:value-of select="ct2_ten"/></td>
								<td class="align-c"><xsl:value-of select="ct3"/></td>
								<td class="align-c"><xsl:value-of select="ct4"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct5)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct6)"/></td>
	         					<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct7)"/></td>
	         					<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct8)"/></td>
	         				</tr>	
	         		</xsl:for-each>	
	         		<tr>
						<td class="align-c" colspan="2"><b>Tổng cộng</b></td>
						<td class="align-c"><b>[36]</b></td>
						<td/>
						<td/>
						<td/>
						<td/>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiTBVMT_TN/PhiBVMT/tongCong)"/></b></td>
					</tr>
					
				
						</table>
							<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
		<xsl:call-template name="tkhaiFooter"/>
		</div>	
		</div>
		
					</xsl:template>	

</xsl:stylesheet>