<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader_02TK_SDDPNN">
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
					<td class="align-c">
						<b>[01]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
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
			<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
			<div><b>1. Người nộp thuế </b></div>
			<table class="ttinnnt_table">
				<tr>
					<td colspan="3">	[04] Tên tổ chức: <xsl:value-of select="$ttkthue/NNT/tenNNT"/></td>
				</tr>
				<tr>
					<td colspan="3"> [05] Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/></td>
				</tr>
				<tr>
					<td> [06] Địa chỉ nhận thông báo thuế: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>	</td>
				</tr>
				<tr>
					<td>[06.1] Tổ/thôn: <xsl:value-of select="$tkchinh/NguoiNopThue/ct06_1"/></td>
					<td colspan="2">[06.2] Phường/xã/thị trấn: <xsl:value-of select="$ttkthue/NNT/phuongXa"/>	</td>
				</tr>
				<tr>
					<td>[06.3]Quận/Huyện: <xsl:value-of select="$ttkthue/NNT/tenHuyenNNT"/>				</td>
					<td colspan="2">[06.4]  Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>					</td>
				</tr>
				<tr>
					<td>[07]  Điện thoại: <xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/>					</td>
					<td>[08] Số tài khoản-tại ngân hàng (nếu có): <xsl:value-of select="$tkchinh/NguoiNopThue/ct08"/>					</td>
				</tr>
				<tr>
					<td>[09] Tên tổ chức: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>					</td>
				</tr>
				<tr>
					<td><b>2. Đại lý thuế (nếu có)</b></td>
				</tr>
				<xsl:if test="not($ttkthue/DLyThue)">
					<tr>
						<td colspan="3">[10] Mã số thuế: 	</td>
					</tr>
					<tr colspan="3">
						<td>[11] Địa chỉ nhận thông báo thuế:                   </td>
					</tr>
					<tr colspan="3">
						<td>[11.1] Phường/xã/thị trấn:                         </td>
					</tr>
					<tr>
						<td>[11.2] Quận/Huyện:                         </td>
						<td colspan="2">[11.3] Tỉnh/Thành phố:                         </td>
					</tr>
					<tr>
						<td>[11.4] Điện thoại:                         </td>
						<td>[11.5] Fax:                         </td>
						<td>[11.6] E-mail:                         </td>
					</tr>
					<tr>
						<td>[11.7]  Hợp đồng đại lý thuế: Số                          </td>
						<td colspan="2"> Ngày: 
                        </td>
					</tr>
				</xsl:if>
				<xsl:if test="$ttkthue/DLyThue">
					<tr>
						<td colspan="3">
							[10] Mã số thuế: 
							<xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
						</td>
					</tr>
					<tr colspan="3">
						<td>
							[11] Địa chỉ nhận thông báo thuế: <xsl:value-of select="$ttkthue/DLyThue/dchiDLyThue"/>
						</td>
					</tr>
					<tr colspan="3">
						<td>
							[11.1] Phường/xã/thị trấn: <xsl:value-of select="$tkchinh/DaiLyThue/ct11_1"/>
						</td>
					</tr>
					<tr>
						<td>
							[11.2] Quận/Huyện: <xsl:value-of select="$ttkthue/DLyThue/tenHuyenDLyThue"/>
						</td>
						<td colspan="2">
							[11.3] Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/DLyThue/tenTinhDLyThue"/>
						</td>
					</tr>
					<tr>
						<td>
							[11.4] Điện thoại: <xsl:value-of select="$ttkthue/DLyThue/dthoaiDLyThue"/>
						</td>
						<td>
							[11.5] Fax: <xsl:value-of select="$ttkthue/DLyThue/faxDLyThue"/>
						</td>
						<td>
							[11.6] E-mail: <xsl:value-of select="$ttkthue/DLyThue/emailDLyThue"/>
						</td>
					</tr>
					<tr>
						<td>
							[11.7]  Hợp đồng đại lý thuế: Số  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
						</td>
						<td colspan="2"> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
						</td>
					</tr>
				</xsl:if>
			</table>
		</div>
		<div class="giahan_div">
			<xsl:if test="$ttkthue/TKhaiThue/giaHan">
				<xsl:if test="$ttkthue/TKhaiThue/giaHan = 'true' ">
					<table>
						<tr>
							<td>[X]Gia hạn
                            </td>
						</tr>
						<tr>
							<td>Trường hợp được gia hạn: <xsl:value-of select="$tkchinh/lyDoGiaHan"/>
							</td>
						</tr>
					</table>
				</xsl:if>
				<xsl:if test="$ttkthue/TKhaiThue/giaHan = '' ">
					<table>
						<tr>
							<td>[]Gia hạn
                            </td>
						</tr>
					</table>
				</xsl:if>
			</xsl:if>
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
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 156/2013/TT-BTC ngày 6/11/2013  của Bộ Tài chính '"/>
		 <xsl:call-template name="tkhaiHeader_02TK_SDDPNN">
		<xsl:with-param name="mauTKhai" select="'02/TK-SDDPNN'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
	  </xsl:call-template>

		<div class="ndungtkhai_div">
            <div class="content">
            <div><b>3. Thửa đất chịu thuế</b></div>
				<table class="ttinnnt_table">
					<tr>
					     <td colspan="2"> [12] Địa chỉ: <xsl:value-of select="$tkchinh/ThuaDatChiuThue/ct12"/> </td>
					     <td>[13] Tổ/Thôn: <xsl:value-of select="$tkchinh/ThuaDatChiuThue/ct13"/></td>
				    </tr>	
				    <tr>
					     <td>[14] Phường/xã/thị trấn: <xsl:value-of select="$tkchinh/ThuaDatChiuThue/ct14"/> </td>
					     <td>[15]  Quận/huyện: <xsl:value-of select="$tkchinh/ThuaDatChiuThue/ct15_ten"/></td>
					     <td>[16] Tỉnh/Thành phố: <xsl:value-of select="$tkchinh/ThuaDatChiuThue/ct16_ten"/></td>
				    </tr>	
				    <tr>
					     <td colspan="2"> [17] Đã có giấy chứng nhận (GCN) số: <xsl:value-of select="$tkchinh/ThuaDatChiuThue/ct17"/> </td>
					     <td>[17.1] Ngày cấp: <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ThuaDatChiuThue/ct17_1,'dd/mm/yyyy')"/></td>
				    </tr>	
				    <tr>
					     <td>[17.2] Thửa đất số: <xsl:value-of select="$tkchinh/ThuaDatChiuThue/ct17_2"/> </td>
					     <td>[17.3] Tờ bản đồ số: <xsl:value-of select="$tkchinh/ThuaDatChiuThue/ct17_3"/></td>
					     <td>[17.4] Diện tích: <xsl:value-of select="$tkchinh/ThuaDatChiuThue/ct17_4"/></td>
				    </tr>	
				    <tr>
					     <td>[17.5] Mục đích sử dụng: <xsl:value-of select="$tkchinh/ThuaDatChiuThue/ct17_5"/> </td>
				    </tr>	
				</table>
			<div><b>4. [18] Đối tượng miễn,  giảm thuế: <xsl:value-of select="$tkchinh/DoiTuongMienGiam/ct18"/></b></div>
			<div><b>5. Căn cứ tính thuế: </b></div>
			<table class="ttinnnt_table">
					<tr>
					     <td> [19] Diện tích đất thực tế sử dụng: <xsl:value-of select="$tkchinh/CanCuTinhThue/ct19"/> </td>
				    </tr>	
				    <tr>
					     <td> [20] Thông tin xác định giá đất:</td>
				    </tr>	
				    <tr>
					     <td> [20.1] Loại đất:  <xsl:value-of select="$tkchinh/CanCuTinhThue/ct20_1"/> </td>
				    </tr>	
				    <tr>
					     <td> [20.2] Tên đường/vùng: <xsl:value-of select="$tkchinh/CanCuTinhThue/ct20_2"/> </td>
				    </tr>	
				    <tr>
					     <td> [20.3] Đoạn đường/khu vực: <xsl:value-of select="$tkchinh/CanCuTinhThue/ct20_3"/> </td>
				    </tr>	
				    <tr>
					     <td> [20.4] Loại đường: <xsl:value-of select="$tkchinh/CanCuTinhThue/ct20_4"/> </td>
					     <td> [20.5] Vị trí/hạng: <xsl:value-of select="$tkchinh/CanCuTinhThue/ct20_5"/> </td>
				    </tr>	
				    <tr>
					     <td> [20.6] Giá đất: <xsl:value-of select="$tkchinh/CanCuTinhThue/ct20_6"/> </td>
					     <td> [20.7] Hệ số (đường/hẻm): <xsl:value-of select="$tkchinh/CanCuTinhThue/ct20_7"/> </td>
				    </tr>	
				    <tr>
					     <td> [20.8] Giá 1 m2 đất <i>(Giá đất theo mục đích sử dụng):</i> <xsl:value-of select="$tkchinh/CanCuTinhThue/ct20_8"/> </td>
				    </tr>	
			</table>
			<div><b>6. Tính thuế </b></div>
			<div><b>6.1 </b> Đất ở <i>(Tính cho đất ở, bao gồm cả trường hợp sử dụng đất ở để kinh doanh)</i></div>
			<div>Tính trên diện tích có quyền sử dụng</div>
			<table class="ttinnnt_table">
					<tr>
					     <td> [21] Diện tích: <xsl:value-of select="$tkchinh/TinhThue/CT6_1/ct21"/> </td>
					     <td> [22] Số thuế phải nộp: <xsl:value-of select="$tkchinh/TinhThue/CT6_1/ct22"/> </td>
				    </tr>	
				    <tr>
					     <td/>
					     <td> <i>[22]=[21]*[20.8]*0,03%</i></td>
				    </tr>	
			</table>
			<div><b>6.2 </b> Đất ở nhà nhiều tầng, có nhiều hộ ở - Tính trên diện tích sàn có quyền sử dụng  </div>
			<table class="ttinnnt_table">
					<tr>
					     <td> [23] Diện tích: <xsl:value-of select="$tkchinh/TinhThue/CT6_2/ct23"/> </td>
					     <td> [24] Hệ số phân bổ: <xsl:value-of select="$tkchinh/TinhThue/CT6_2/ct24"/> </td>
					     <td> [25] Số thuế phải nộp: <xsl:value-of select="$tkchinh/TinhThue/CT6_2/ct25"/> </td>
				    </tr>	
				    <tr>
					     <td/>
					     <td/>
					     <td> <i>[25]=[23]*[24]*[20.8]*0,03% </i></td>
				    </tr>	
			</table>
			<div><b>6.3 </b> Đất sản xuất kinh doanh – Tính trên diện tích sử dụng đúng mục đích  </div>
			<table class="ttinnnt_table">
					<tr>
					     <td>[26] Diện tích: <xsl:value-of select="$tkchinh/TinhThue/CT6_3/ct26"/> </td>
					     <td>[27] Số thuế phải nộp <i>([27]=[26]*[20.8]*0,03% ): </i><xsl:value-of select="$tkchinh/TinhThue/CT6_3/ct27"/> </td>
				    </tr>	
			</table>
			<div><b>6.4 </b> Đất sử dụng không đúng mục đích hoặc chưa sử dụng theo đúng quy định:  </div>
			<table class="ttinnnt_table">
					<tr>
					     <td>[28] Mục đích đang sử dụng: <xsl:value-of select="$tkchinh/TinhThue/CT6_4/ct28"/> </td>
					     <td>[29] Hệ số phân bổ  <i>(đối với nhà chung cư): </i><xsl:value-of select="$tkchinh/TinhThue/CT6_4/ct29"/> </td>
				    </tr>	
				    <tr>
					     <td/>
					     <td> <i>( Khi không điền hoặc để bằng 0, hệ số sẽ được tính bằng 1)</i></td>
				    </tr>	
				    <tr>
					     <td>[30] Diện tích: <xsl:value-of select="$tkchinh/TinhThue/CT6_4/ct30"/> </td>
					     <td>[31] Giá 1m2 đất: <xsl:value-of select="$tkchinh/TinhThue/CT6_4/ct31"/> </td>
				    </tr>	
				    <tr>
					     <td>[32] Số thuế phải nộp <i>([32]=[30]*[31]*[29]*0,15% ):</i> <xsl:value-of select="$tkchinh/TinhThue/CT6_4/ct32"/> </td>
				    </tr>	
			</table>
			<div><b>6.5 </b> Đất lấn, chiếm</div>
			<table class="ttinnnt_table">
					<tr>
					     <td>[33] Mục đích đang sử dụng: <xsl:value-of select="$tkchinh/TinhThue/CT6_5/ct33"/> </td>
					     <td>[34] Hệ số phân bổ  <i>(đối với nhà chung cư): </i><xsl:value-of select="$tkchinh/TinhThue/CT6_5/ct34"/> </td>
				    </tr>	
				    <tr>
					     <td/>
					     <td> <i>(Khi không điền hoặc để bằng 0, hệ số sẽ được tính bằng 1)</i></td>
				    </tr>	
				    <tr>
					     <td>[35] Diện tích: <xsl:value-of select="$tkchinh/TinhThue/CT6_5/ct35"/> </td>
					     <td>[36] Giá 1m2 đất: <xsl:value-of select="$tkchinh/TinhThue/CT6_5/ct36"/> </td>
				    </tr>	
				    <tr>
					     <td>[37] Số thuế phải nộp  <i>([37]=[35]*[36]*[34]*0,2% ): </i> <xsl:value-of select="$tkchinh/TinhThue/CT6_5/ct37"/> </td>
				    </tr>	
			</table>
			<div><b>7. [38] Tổng số thuế phải nộp trước miễn giảm </b><i>([38]=[22]+[25]+[27]+[32]+[37]):</i> <xsl:value-of select="$tkchinh/SoThuePhaiNopTruocMG/ct38"/></div>
			<div><b>8. [39] Số thuế được miễn, giảm: </b><xsl:value-of select="$tkchinh/SoThueMienGiam/ct39"/></div>
			<div><b>9. [40] Tổng số thuế phải nộp  </b><i>([40]=[38] - [39]): </i> <xsl:value-of select="$tkchinh/SoThuePhaiNop/ct40"/></div>
			<div><b>10. [41] Nộp một lần cho 5 năm (trong chu kỳ ổn định 5 năm)  </b><i>([41]=[40]* 5): </i> <xsl:value-of select="$tkchinh/NopMotLan5Nam/ct41"/></div>
			<div><b>11 .Thời hạn nộp thuế: </b></div>
			<div>[<xsl:if test="$tkchinh/ThoiHanNopThue/NopMotLan = 'true' or $tkchinh/ThoiHanNopThue/NopMotLan = '1'">x</xsl:if>] Nộp thuế một lần trong năm.</div>
			<div>[<xsl:if test="$tkchinh/ThoiHanNopThue/NopHaiLan = 'true' or $tkchinh/ThoiHanNopThue/NopHaiLan = '1'">x</xsl:if>] Nộp thuế theo 2 lần trong năm.</div>
			<div>[<xsl:if test="$tkchinh/ThoiHanNopThue/NopOnDinh = 'true' or $tkchinh/ThoiHanNopThue/NopOnDinh = '1'">x</xsl:if>] Nộp thuế cho cả thời kỳ ổn định: Năm: <xsl:value-of select="$tkchinh/ThoiHanNopThue/nam"/></div>
				
<table style="page-break-inside: avoid;">
<tr>
<td>	   
	 <xsl:call-template name="tkhaiFooter"/>
	<br/>
<div id="sigDiv"/>
</td>
</tr>
</table>	
	</div>
		</div>
		
		
	</xsl:template>		
</xsl:stylesheet>